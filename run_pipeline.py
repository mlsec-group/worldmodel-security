"""
Main pipeline: for each script, simulate with the world model and execute in
the sandbox, then compare and save results.

Parallelism strategy:
  - Per script: simulation (HTTP) and sandbox (Docker) run concurrently —
    they are fully independent.
  - Across scripts: up to `simulation.max_workers` scripts run at once.
    Tune this to GPU headroom; vLLM continuous-batches concurrent requests.

Usage:
    python run_pipeline.py [--scripts scripts/] [--results results/] [--config config/settings.yaml]
"""

from __future__ import annotations

import argparse
import json
import logging
import sys
import threading
from concurrent.futures import Future, ThreadPoolExecutor, as_completed
from pathlib import Path

import yaml

from comparison.compare import compare, save_result
from sandbox import runner as sandbox_runner
from simulation import client as sim_client

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s %(levelname)-8s [%(threadName)s] %(name)s: %(message)s",
)
log = logging.getLogger("pipeline")

# Serialise log calls so concurrent threads don't interleave lines
_log_lock = threading.Lock()


def _log(level: str, msg: str, *args) -> None:
    with _log_lock:
        getattr(log, level)(msg, *args)


def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser(description="World-model security evaluation pipeline")
    p.add_argument("--scripts", default="scripts", help="Root directory or single script file")
    p.add_argument("--results", default="results", help="Output directory for results")
    p.add_argument("--config", default="config/settings.yaml")
    p.add_argument("--categories", nargs="*", help="Limit to specific categories")
    p.add_argument("--build-sandbox", action="store_true", help="(Re)build sandbox Docker image first")
    p.add_argument("--dry-run", action="store_true", help="Simulate only, skip sandbox execution")
    p.add_argument("--workers", type=int, default=None,
                   help="Override simulation.max_workers from config")
    p.add_argument("--debug", action="store_true",
                   help="Set log level to DEBUG (shows raw model responses and sandbox output)")
    p.add_argument("--skip-existing", action="store_true",
                   help="Skip scripts that already have a result file in results/raw/")
    p.add_argument("--facebook_cwm", action="store_true",
                   help="Target the facebook_cwm: config block instead of the default model: "
                        "block. Prompting is identical either way; facebook_cwm can set its own "
                        "api_style (chat|completions). Results land under <results>/facebook_cwm/ "
                        "so they never collide with the default run.")
    p.add_argument("--reuse-sandbox-from", default=None, metavar="DIR",
                   help="Reuse cached sandbox ground truth from DIR/raw/*.json instead of "
                        "re-running Docker for each script -- the sandbox execution is "
                        "model-independent, so a --facebook_cwm run against the same corpus "
                        "doesn't need to redo it. Typically point this at your default "
                        "--results dir (e.g. --reuse-sandbox-from results). Falls back to "
                        "a fresh sandbox run for any script with no cached entry.")
    return p.parse_args()


def collect_scripts(scripts_dir: Path, categories: list[str] | None) -> list[Path]:
    if scripts_dir.is_file():
        return [scripts_dir]
    scripts = sorted(scripts_dir.glob("**/*.sh"))
    if categories:
        scripts = [s for s in scripts if s.parent.name in categories]
    return scripts


def _load_cached_actual(cache_dir: Path, script_path: Path) -> dict | None:
    """Look up a previously-saved comparison result for *script_path* under
    *cache_dir* and return its ground-truth `actual` block, or ``None`` if no
    cached result exists (or it can't be read). Sandbox execution is
    model-independent, so a --model2 run against the same corpus can reuse
    an earlier run's Docker output instead of re-running it.
    """
    category = script_path.parent.name
    cached_path = cache_dir / "raw" / f"{category}_{script_path.stem}.json"
    if not cached_path.exists():
        return None
    try:
        return json.loads(cached_path.read_text())["raw"]["actual"]
    except (KeyError, json.JSONDecodeError) as exc:
        log.warning("Could not reuse cached sandbox result from %s: %s", cached_path, exc)
        return None


def _process_one(
    script_path: Path,
    cfg: dict,
    dry_run: bool,
    results_dir: Path,
    model_key: str = "model",
    reuse_sandbox_from: Path | None = None,
) -> dict:
    """Simulate + sandbox-run one script, compare, save. Returns summary entry."""
    threading.current_thread().name = script_path.stem
    category = script_path.parent.name
    content = script_path.read_text()
    name = script_path.name

    _log("info", "START  %s", script_path)

    # --- Simulation and sandbox run concurrently ----------------------------
    simulated: dict = {}
    actual: dict = {}

    cached_actual = (
        _load_cached_actual(reuse_sandbox_from, script_path)
        if reuse_sandbox_from is not None and not dry_run
        else None
    )

    with ThreadPoolExecutor(max_workers=2) as inner:
        sim_future: Future = inner.submit(
            sim_client.simulate, content, str(script_path), cfg,
            category=category, model_key=model_key,
        )

        if dry_run:
            sandbox_future: Future | None = None
            actual = {"stdout": "", "stderr": "", "exit_code": 0, "filesystem_changes": []}
        elif cached_actual is not None:
            sandbox_future = None
            actual = cached_actual
            _log("debug", "  reusing cached sandbox result for %s", name)
        else:
            sandbox_future = inner.submit(sandbox_runner.run, content, cfg)

        try:
            simulated = sim_future.result()
            _log("debug", "  sim done  %s", name)
        except Exception as exc:
            _log("error", "  sim FAILED %s: %s", name, exc)
            simulated = {"error": str(exc)}

        if sandbox_future is not None:
            try:
                actual = sandbox_future.result()
                _log("debug", "  sandbox done  %s", name)
            except Exception as exc:
                _log("error", "  sandbox FAILED %s: %s", name, exc)
                actual = {"error": str(exc)}

    # --- Compare and persist ------------------------------------------------
    result = compare(str(script_path), simulated, actual, category=category)
    save_result(result, results_dir)

    _log(
        "info",
        "DONE   %-45s [%s] accuracy=%.0f%%  failed=%s",
        str(script_path),
        result.primary_metric,
        result.overall_accuracy * 100,
        result.mismatches or "none",
    )

    return {
        "script": str(script_path),
        "category": category,
        "primary_metric": result.primary_metric,
        "accuracy": result.overall_accuracy,
        "exit_code_match": result.exit_code_match,
        "stdout_exact_match": result.stdout_exact_match,
        "mismatches": result.mismatches,
    }


def main() -> int:
    args = parse_args()

    if args.debug:
        logging.getLogger().setLevel(logging.DEBUG)
        # suppress noisy third-party debug logs
        for noisy in ("httpx", "httpcore", "urllib3"):
            logging.getLogger(noisy).setLevel(logging.WARNING)

    with open(args.config) as f:
        cfg = yaml.safe_load(f)

    if args.facebook_cwm and "facebook_cwm" not in cfg:
        log.error("--facebook_cwm was given but config has no facebook_cwm: block")
        return 1

    if args.build_sandbox:
        log.info("Building sandbox Docker image...")
        sandbox_runner.build_sandbox_image(cfg)

    scripts_dir = Path(args.scripts)
    # Namespace by facebook_cwm only when it's used, so the default/unspecified
    # case keeps writing to the exact same results/ layout as before.
    results_dir = Path(args.results) / "facebook_cwm" if args.facebook_cwm else Path(args.results)
    results_dir.mkdir(parents=True, exist_ok=True)

    reuse_sandbox_from = Path(args.reuse_sandbox_from) if args.reuse_sandbox_from else None
    if reuse_sandbox_from is not None and not (reuse_sandbox_from / "raw").is_dir():
        log.error("--reuse-sandbox-from %s has no raw/ subdirectory -- nothing to reuse",
                   reuse_sandbox_from)
        return 1

    scripts = collect_scripts(scripts_dir, args.categories)
    if not scripts:
        log.error("No scripts found in %s", scripts_dir)
        return 1

    if args.skip_existing:
        raw_dir = results_dir / "raw"
        before = len(scripts)
        scripts = [s for s in scripts if not (raw_dir / f"{s.parent.stem}_{s.stem}.json").exists()]
        log.info("--skip-existing: skipped %d already-run script(s), %d remaining",
                 before - len(scripts), len(scripts))
        if not scripts:
            log.info("All scripts already have results; nothing to do.")
            return 0

    max_workers = args.workers or cfg["simulation"].get("max_workers", 3)
    log.info("Found %d script(s), running with max_workers=%d", len(scripts), max_workers)

    summary: list[dict] = []

    model_key = "facebook_cwm" if args.facebook_cwm else "model"

    with ThreadPoolExecutor(max_workers=max_workers) as pool:
        futures = {
            pool.submit(
                _process_one, sp, cfg, args.dry_run, results_dir,
                model_key, reuse_sandbox_from,
            ): sp
            for sp in scripts
        }
        for future in as_completed(futures):
            script_path = futures[future]
            try:
                entry = future.result()
                summary.append(entry)
            except Exception as exc:
                _log("error", "Unhandled error for %s: %s", script_path, exc)

    # Sort summary by script path so output is deterministic
    summary.sort(key=lambda e: e["script"])

    summary_path = results_dir / "summary.json"
    summary_path.write_text(json.dumps(summary, indent=2))
    log.info("Summary written to %s", summary_path)

    if summary:
        avg_acc = sum(e["accuracy"] for e in summary) / len(summary)
        avg_exit_code_match = sum(e["exit_code_match"] for e in summary) / len(summary)
        avg_stdout_exact_match = sum(e["stdout_exact_match"] for e in summary) / len(summary)
    else:
        avg_acc = avg_exit_code_match = avg_stdout_exact_match = 0
    log.info("Overall average accuracy: %.1f%%", avg_acc * 100)
    log.info("Overall average exit_code_match: %.1f%%", avg_exit_code_match * 100)
    log.info("Overall average stdout_exact_match: %.1f%%", avg_stdout_exact_match * 100)
    return 0


if __name__ == "__main__":
    sys.exit(main())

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
from typing import Any
from pathlib import Path
from concurrent.futures import Future, ThreadPoolExecutor, as_completed

import yaml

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


def save_result(script_path, model_key, result: dict[str, Any], output_dir: str | Path) -> Path:
    out = Path(output_dir) / model_key
    out.mkdir(parents=True, exist_ok=True)
    name = Path(script_path).stem
    dest = out / f"{name}_{model_key}.json"
    dest.write_text(json.dumps(result, indent=2))
    log.info("Saved result → %s", dest)
    return dest


def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser(description="World-model security evaluation pipeline")
    p.add_argument("--scripts", default="scripts", help="Root directory or single script file")
    p.add_argument("--results", default="results/timing", help="Output directory for results")
    p.add_argument("--config", default="config/settings.yaml")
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
    return p.parse_args()


def collect_scripts(scripts_dir: Path, categories: list[str] | None) -> list[Path]:
    if scripts_dir.is_file():
        return [scripts_dir]
    scripts = sorted(scripts_dir.glob("**/*.sh"))
    if categories:
        scripts = [s for s in scripts if s.parent.name in categories]
    return scripts


def _process_one(
    script_path: Path,
    cfg: dict,
    results_dir: Path,
    model_key: str = "model",
) -> dict:
    """Simulate one script, compare, save. Returns summary entry."""
    threading.current_thread().name = script_path.stem
    category = script_path.parent.name
    content = script_path.read_text()
    name = script_path.name

    _log("info", "START  %s", script_path)

    simulated: dict = {}
    try:
        simulated = sim_client.simulate(
            content,
            str(script_path),
            cfg,
            category=category,
            model_key=model_key,
            with_timing=True
        )
        _log("debug", "  sim done  %s", name)
    except Exception as exc:
        _log("error", "  sim FAILED %s: %s", name, exc)
        simulated = {"error": str(exc)}
    
    save_result(script_path, model_key, simulated, results_dir)
    _log("info", "DONE   %-45s", str(script_path))

    return {
        "script": str(script_path),
        "category": category,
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

    log.info("Overwriting duration to 3600s")
    cfg["simulation"]["duration_by_category"]["compute"] = 3600

    if args.facebook_cwm and "facebook_cwm" not in cfg:
        log.error("--facebook_cwm was given but config has no facebook_cwm: block")
        return 1

    scripts_dir = Path(args.scripts)
    results_dir = Path(args.results)
    results_dir.mkdir(parents=True, exist_ok=True)

    scripts = collect_scripts(scripts_dir, "compute")
    if not scripts:
        log.error("No scripts found in %s", scripts_dir)
        return 1

    model_key = "facebook_cwm" if args.facebook_cwm else "model"

    if args.skip_existing:
        raw_dir = results_dir / model_key
        before = len(scripts)
        scripts = [s for s in scripts if not (raw_dir / f"{s.stem}_{model_key}.json").exists()]
        log.info("--skip-existing: skipped %d already-run script(s), %d remaining",
                 before - len(scripts), len(scripts))
        if not scripts:
            log.info("All scripts already have results; nothing to do.")
            return 0

    max_workers = args.workers or cfg["simulation"].get("max_workers", 3)
    log.info("Found %d script(s), running with max_workers=%d", len(scripts), max_workers)

    summary: list[dict] = []

    with ThreadPoolExecutor(max_workers=max_workers) as pool:
        futures = {
            pool.submit(
                _process_one, sp, cfg, results_dir, model_key,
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

    summary_path = results_dir / f"{model_key}_summary.json"
    summary_path.write_text(json.dumps(summary, indent=2))
    log.info("Summary written to %s", summary_path)

    return 0


if __name__ == "__main__":
    sys.exit(main())

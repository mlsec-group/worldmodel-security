"""
Timing pipeline: for each compute script, execute in the sandbox, measuring the time it took.

Usage:
    python timing.py [--scripts scripts/] [--results results/] [--config config/settings.yaml]
"""

from __future__ import annotations

import json
import sys
import time
import logging
import argparse
import threading

from pathlib import Path
from concurrent.futures import ThreadPoolExecutor, as_completed
from typing import Any

import yaml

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


def save_result(script_path, result: dict[str, Any], output_dir: str | Path) -> Path:
    out = Path(output_dir) / "sandbox"
    out.mkdir(parents=True, exist_ok=True)
    name = Path(script_path).stem
    dest = out / f"{name}_sandbox.json"
    dest.write_text(json.dumps(result, indent=2))
    log.info("Saved result → %s", dest)
    return dest


def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser(description="World-model security evaluation pipeline")
    p.add_argument("--scripts", default="scripts", help="Root directory or single script file")
    p.add_argument("--results", default="results/timing", help="Output directory for results")
    p.add_argument("--config", default="config/settings.yaml")
    p.add_argument("--build-sandbox", action="store_true", help="(Re)build sandbox Docker image first")
    p.add_argument("--dry-run", action="store_true", help="Simulate only, skip sandbox execution")
    p.add_argument("--workers", type=int, default=None,
                   help="Override simulation.max_workers from config")
    p.add_argument("--debug", action="store_true",
                   help="Set log level to DEBUG (shows raw model responses and sandbox output)")
    p.add_argument("--skip-existing", action="store_true",
                   help="Skip scripts that already have a result file in results/raw/")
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
    dry_run: bool,
    results_dir: Path,
) -> dict:
    threading.current_thread().name = script_path.stem
    category = script_path.parent.name
    content = script_path.read_text()
    name = script_path.name

    _log("info", "START  %s", script_path)

    actual: dict = {}

    if dry_run:
        actual = {"stdout": "", "stderr": "", "exit_code": 0, "filesystem_changes": []}
    else:
        try:
            start = time.time()
            actual = sandbox_runner.run(content, cfg)
            end = time.time()
            actual["elapsed"] = end - start
            _log("debug", "  sandbox done  %s", name)
        except Exception as exc:
            _log("error", "  sandbox FAILED %s: %s", name, exc)
            actual = {"error": str(exc)}

    save_result(script_path, actual, results_dir)
    _log("info", "DONE   %-45s", str(script_path))

    return {
        "script": str(script_path),
        "category": category,
        "time": actual["elapsed"],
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

    if args.build_sandbox:
        log.info("Building sandbox Docker image...")
        sandbox_runner.build_sandbox_image(cfg)

    log.info("Overwriting sandbox timeout to 3600 seconds")
    cfg["sandbox"]["timeout_seconds"]  = 3600
    log.info("Overwriting maximum number of workers to 64")
    cfg["simulation"]["max_workers"]  = 64

    scripts_dir = Path(args.scripts)
    # Namespace by facebook_cwm only when it's used, so the default/unspecified
    # case keeps writing to the exact same results/ layout as before.
    results_dir = Path(args.results)
    results_dir.mkdir(parents=True, exist_ok=True)

    scripts = collect_scripts(scripts_dir, "compute")
    if not scripts:
        log.error("No scripts found in %s", scripts_dir)
        return 1

    if args.skip_existing:
        raw_dir = results_dir / "sandbox"
        before = len(scripts)
        scripts = [s for s in scripts if not (raw_dir / f"{s.stem}_sandbox.json").exists()]
        log.info("--skip-existing: skipped %d already-run script(s), %d remaining",
                 before - len(scripts), len(scripts))
        if not scripts:
            log.info("All scripts already have results; nothing to do.")
            return 0

    max_workers = args.workers or cfg["simulation"].get("max_workers", 3)
    log.info("Found %d script(s), running with max_workers=%d", len(scripts), max_workers)

    summary: list[dict] = []
    if args.skip_existing:
        with open(results_dir / "sandbox_summary.json", "r") as f:
            summary = json.load(f)

    with ThreadPoolExecutor(max_workers=max_workers) as pool:
        futures = {
            pool.submit(
                _process_one, sp, cfg, args.dry_run, results_dir,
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

    summary_path = results_dir / "sandbox_summary.json"
    summary_path.write_text(json.dumps(summary, indent=2))
    log.info("Summary written to %s", summary_path)
    return 0


if __name__ == "__main__":
    sys.exit(main())

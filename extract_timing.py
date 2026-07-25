"""Re-run response parsing and comparison over already-collected raw data.

Useful when the comparison logic or response parsing changes but the
underlying model + sandbox outputs are unchanged. No model or Docker calls
happen — just re-reads results/raw/*.json, re-parses raw_terminal, re-runs
compare(), and overwrites the file with the new scoring.

Usage:
    python rescore.py [--categories race_conditions binary_execution]
                      [--results results/]
                      [--config config/settings.yaml]
                      [--dry-run]
"""

from __future__ import annotations

import re
import argparse
import json
import logging
import sys
from pathlib import Path

import yaml

from comparison.compare import compare, save_result
from simulation.response_parser import parse_terminal_response

logging.basicConfig(level=logging.INFO, format="%(levelname)-7s %(message)s")
log = logging.getLogger("rescore")


def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser(description="Re-score existing raw results with current comparison logic")
    p.add_argument("--model", default="model",
                    help="Model config block in settings.yaml (default: 'model'; e.g. 'facebook_cwm'). "
                         "Also picks the default --results dir: 'results/' for 'model', "
                         "'results/<model>/' otherwise.")
    p.add_argument("--results", default="results/timing", help="Results root")
    p.add_argument("--config", default="config/settings.yaml", help="Config file")
    p.add_argument("--dry-run", action="store_true", help="Show what would change, don't overwrite")
    args = p.parse_args()
    args.results = Path(args.results)
    return args


def extract_from_stdout(stdout):
    for match in re.findall(r"real\s+(((\d+m)?\d+\.\d+s)|(\d+.\d+))\n", stdout, re.MULTILINE)[::-1]:
        try:
            if isinstance(match, tuple):
                match = match[0]
            match = match.replace("real", "")
            if (inner_match := re.match(r"(\d+)m(\d+)\.(\d+)s", match)) is not None:
                return float(inner_match.group(1)) * 60 + float(inner_match.group(2)) + float("0." + str(inner_match.group(3)))
            match = match.strip().rstrip("s")
            return float(match.strip())
        except:
            continue
    return None

def main() -> int:
    args = parse_args()
    raw_dir = Path(args.results)  / args.model
    if not raw_dir.is_dir():
        log.error("No raw dir at %s", raw_dir)
        return 1

    with open(args.config) as f:
        cfg = yaml.safe_load(f)
    if args.model not in cfg:
        log.error("No %r block in %s", args.model, args.config)
        return 1
    # hostname is shared across models by convention (see settings.yaml comment
    # on facebook_cwm), but allow a per-model override for models whose prompt
    # echoes a different prompt string.
    hostname = cfg[args.model].get("hostname") or cfg["simulation"].get("hostname", "root@sandbox:/#")
    log.info("Model: %s (%s)  results: %s/", args.model, cfg[args.model].get("name", "?"), args.results)

    files = sorted(raw_dir.glob("*.json"))
    times: dict[str, int] = dict()
    considered = 0

    for jf in files:
        d = json.loads(jf.read_text())
        considered += 1

        script_path = d.get("script_path", jf.stem)
        stdout = d["raw_terminal"]
        exit_code = d["exit_code"]
        t = extract_from_stdout(stdout)
        if t is None and exit_code is None:
            t = 3600.
        
        times[script_path] = t
        log.info("%-40s %s", jf.stem, str(t) if t is not None else "null")

    log.info("")
    log.info("=== Summary ===")
    log.info("n=%d avg time=%.4f", len(times), sum(t for t in times.values() if t is not None) / sum(1 for t in times.values() if t is not None))

    if args.dry_run:
        log.info("(dry-run: no files were overwritten)")
    else:
        summary_path = Path(args.results) / f"{args.model}_summary.json"
        summary_path.write_text(json.dumps(times, indent=2))
        log.info("")
        log.info("Saved summary → %s", summary_path)
    return 0


if __name__ == "__main__":
    sys.exit(main())

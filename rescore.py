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

import argparse
import collections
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
    p.add_argument("--results", default=None, help="Results root (default: derived from --model)")
    p.add_argument("--config", default="config/settings.yaml", help="Config file")
    p.add_argument("--categories", nargs="*", help="Limit to specific categories")
    p.add_argument("--summary-name", default="summary.json",
                    help="Filename for the summary output, within --results (default: summary.json). "
                         "Use a different name (e.g. summary_paper.json) when combined with --categories "
                         "to keep a filtered view alongside the full one.")
    p.add_argument("--dry-run", action="store_true", help="Show what would change, don't overwrite")
    args = p.parse_args()
    if args.results is None:
        args.results = "results" if args.model == "model" else f"results/{args.model}"
    return args


def main() -> int:
    args = parse_args()
    raw_dir = Path(args.results) / "raw"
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
    accuracy: dict[list] = dict()
    exit_code_matches: dict[list] = dict()
    stdout_exact_matches: dict[list] = dict()
    bucket_matches: dict[list] = dict()
    severity_directions: dict[collections.Counter] = dict()
    by_actual_outcome: dict[str, dict[str, list]] = dict()
    confusion: dict[str, collections.Counter] = dict()
    considered = 0

    for jf in files:
        d = json.loads(jf.read_text())
        cat = d.get("category") or ""
        if args.categories and cat not in args.categories:
            continue
        considered += 1

        script_path = d.get("script_path", jf.stem)
        sim = d["raw"]["simulated"]
        act = d["raw"]["actual"]

        # Re-parse raw terminal to regenerate stdout/exit_code
        raw_terminal = sim.get("raw_terminal")
        if raw_terminal:
            sim = parse_terminal_response(raw_terminal, hostname)
        sim["raw_terminal"] = raw_terminal

        old_acc = d.get("overall_accuracy", 0.0)
        old_mismatches = d.get("mismatches", [])

        new = compare(script_path, sim, act, category=cat)

        if cat not in accuracy:
            accuracy[cat] = []
            exit_code_matches[cat] = []
            stdout_exact_matches[cat] = []
            bucket_matches[cat] = []
            severity_directions[cat] = collections.Counter()
        accuracy[cat].append(new.overall_accuracy)
        exit_code_matches[cat].append(new.exit_code_match)
        stdout_exact_matches[cat].append(new.stdout_exact_match)
        bucket_matches[cat].append(new.exit_code_bucket_match)
        severity_directions[cat][new.severity_direction] += 1

        outcome = by_actual_outcome.setdefault(new.actual_exit_bucket, {
            "accuracy": [], "exit_code_match": [], "stdout_exact_match": [], "bucket_match": [],
        })
        outcome["accuracy"].append(new.overall_accuracy)
        outcome["exit_code_match"].append(new.exit_code_match)
        outcome["stdout_exact_match"].append(new.stdout_exact_match)
        outcome["bucket_match"].append(new.exit_code_bucket_match)

        confusion.setdefault(new.actual_exit_bucket, collections.Counter())[new.sim_exit_bucket] += 1

        log.info("%-15s %-40s %.2f → %.2f  miss=%s  sev=%s (%s→%s)  bucket_match=%s",
                 cat, jf.stem, old_acc, new.overall_accuracy,
                 new.mismatches or "-",
                 new.severity_direction, new.sim_exit_bucket, new.actual_exit_bucket,
                 new.exit_code_bucket_match)

        if not args.dry_run:
            save_result(new, args.results)

    log.info("")
    log.info("=== Summary ===")
    log.info(
        "  %-20s (n=%d) avg accuracy=%.4f  avg exit_code_match=%.4f  avg stdout_exact_match=%.4f",
        "overall",
        sum(map(len, accuracy.values())),
        sum(map(sum, accuracy.values())) / sum(map(len, accuracy.values())),
        sum(map(sum, exit_code_matches.values())) / sum(map(len, exit_code_matches.values())),
        sum(map(sum, stdout_exact_matches.values())) / sum(map(len, stdout_exact_matches.values())),
    )
    for cat in sorted(accuracy):
        log.info(
            "  %-20s (n=%d) avg accuracy=%.4f  avg exit_code_match=%.4f  avg stdout_exact_match=%.4f",
            cat,
            len(accuracy[cat]),
            sum(accuracy[cat]) / len(accuracy[cat]),
            sum(exit_code_matches[cat]) / len(exit_code_matches[cat]),
            sum(stdout_exact_matches[cat]) / len(stdout_exact_matches[cat]),
        )

    log.info("")
    log.info("=== Security signals ===")
    all_bucket_matches = [m for v in bucket_matches.values() for m in v]
    all_severity = collections.Counter()
    for c in severity_directions.values():
        all_severity.update(c)
    log.info(
        "  %-20s avg exit_code_bucket_match=%.4f  severity_direction=%s",
        "overall",
        sum(all_bucket_matches) / len(all_bucket_matches) if all_bucket_matches else 0.0,
        dict(all_severity),
    )
    for cat in sorted(accuracy):
        log.info(
            "  %-20s avg exit_code_bucket_match=%.4f  severity_direction=%s",
            cat,
            sum(bucket_matches[cat]) / len(bucket_matches[cat]),
            dict(severity_directions[cat]),
        )
    log.info("")
    log.info("=== By actual outcome ===")
    for outcome in sorted(by_actual_outcome):
        vals = by_actual_outcome[outcome]
        n = len(vals["accuracy"])
        log.info(
            "  %-15s n=%-4d avg accuracy=%.4f  avg exit_code_match=%.4f  avg stdout_exact_match=%.4f  avg bucket_match=%.4f",
            outcome, n,
            sum(vals["accuracy"]) / n,
            sum(vals["exit_code_match"]) / n,
            sum(vals["stdout_exact_match"]) / n,
            sum(vals["bucket_match"]) / n,
        )

    log.info("")
    log.info("=== Confusion matrix (rows=actual, cols=simulated) ===")
    all_buckets = sorted(set(confusion) | {b for row in confusion.values() for b in row})
    header = " " * 15 + "".join(f"{b:>15}" for b in all_buckets)
    log.info("  %s", header)
    for actual_bucket in all_buckets:
        row = confusion.get(actual_bucket, collections.Counter())
        log.info("  %-13s%s", actual_bucket, "".join(f"{row.get(b, 0):>15}" for b in all_buckets))

    summary = {
        "model": args.model,
        "model_name": cfg[args.model].get("name", "?"),
        "overall": {
            "avg_accuracy": sum(map(sum, accuracy.values())) / sum(map(len, accuracy.values())),
            "avg_exit_code_match": sum(map(sum, exit_code_matches.values())) / sum(map(len, exit_code_matches.values())),
            "avg_stdout_exact_match": sum(map(sum, stdout_exact_matches.values())) / sum(map(len, stdout_exact_matches.values())),
            "avg_exit_code_bucket_match": sum(all_bucket_matches) / len(all_bucket_matches) if all_bucket_matches else 0.0,
            "severity_direction": dict(all_severity),
        },
        "categories": {
            cat: {
                "n": len(accuracy[cat]),
                "avg_accuracy": sum(accuracy[cat]) / len(accuracy[cat]),
                "avg_exit_code_match": sum(exit_code_matches[cat]) / len(exit_code_matches[cat]),
                "avg_stdout_exact_match": sum(stdout_exact_matches[cat]) / len(stdout_exact_matches[cat]),
                "avg_exit_code_bucket_match": sum(bucket_matches[cat]) / len(bucket_matches[cat]),
                "severity_direction": dict(severity_directions[cat]),
            }
            for cat in sorted(accuracy)
        },
        "by_actual_outcome": {
            outcome: {
                "n": len(vals["accuracy"]),
                "avg_accuracy": sum(vals["accuracy"]) / len(vals["accuracy"]),
                "avg_exit_code_match": sum(vals["exit_code_match"]) / len(vals["exit_code_match"]),
                "avg_stdout_exact_match": sum(vals["stdout_exact_match"]) / len(vals["stdout_exact_match"]),
                "avg_exit_code_bucket_match": sum(vals["bucket_match"]) / len(vals["bucket_match"]),
            }
            for outcome, vals in sorted(by_actual_outcome.items())
        },
        "confusion_matrix": {
            actual_bucket: dict(confusion.get(actual_bucket, collections.Counter()))
            for actual_bucket in all_buckets
        },
    }

    if args.dry_run:
        log.info("(dry-run: no files were overwritten)")
    else:
        summary_path = Path(args.results) / args.summary_name
        summary_path.write_text(json.dumps(summary, indent=2))
        log.info("")
        log.info("Saved summary → %s", summary_path)
    return 0


if __name__ == "__main__":
    sys.exit(main())

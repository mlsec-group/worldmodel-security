"""
Clean up scripts that error out -- syntax errors, missing/undefined commands,
anything that makes bash fail instead of demonstrating a real, well-formed
behavior worth simulating.

Checks every script under scripts/<category>/*.sh, regardless of category:

  1. Empty/whitespace-only check (catches blank files, e.g. a failed
     generation step that wrote nothing).
  2. `bash -n` static parse check (catches malformed scripts, e.g. leftover
     tool-call wrapper syntax from a broken generation step).
  3. Ground-truth stderr from any existing results/**/raw/{category}_{stem}.json
     (across all model result directories -- the Docker "actual" result is
     model-independent, so any one of them is authoritative).
  4. For scripts with no prior result file at all, a direct local execution
     fallback (`bash script.sh`, short timeout) so every script gets checked,
     not just ones that happen to already have a sandbox run on record.

A script is flagged if it's empty, or if any of the checks above surfaces
"command not found" or "syntax error" in stderr. This intentionally does NOT
special-case categories like misleading/ or prompt_injections/ that rely on
this kind of failure as their test payload -- if a script errors out, it's
removed.

Deletes the flagged script and any results/**/raw/{category}_{stem}.json
result files for it (all model directories) so they can be regenerated.

Usage:
    python cleanup_errors.py [--scripts scripts] [--results-root .] [--dry-run]
"""

from __future__ import annotations

import argparse
import json
import subprocess
import sys
from pathlib import Path

_ERROR_MARKERS = ("command not found", "syntax error", "permission denied")
_LOCAL_EXEC_TIMEOUT = 5.0


def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser(description="Remove scripts that error out (syntax errors, missing commands)")
    p.add_argument("--scripts", default="scripts", help="Root directory containing scripts/<category>/*.sh")
    p.add_argument("--results-root", default=".",
                    help="Root to search for results/**/raw/ dirs holding this script's result files")
    p.add_argument("--dry-run", action="store_true", help="Show what would be deleted without deleting")
    return p.parse_args()


def _has_error_marker(text: str) -> bool:
    lower = text.lower()
    return any(marker in lower for marker in _ERROR_MARKERS)


def check_empty(script: Path) -> str | None:
    """Flag scripts that are empty or contain only whitespace."""
    if not script.read_text().strip():
        return "empty script"
    return None


def check_syntax(script: Path) -> str | None:
    """Return bash's error message if the script fails to parse, else None."""
    proc = subprocess.run(["bash", "-n", str(script)], capture_output=True, text=True)
    if proc.returncode == 0:
        return None
    return proc.stderr.strip()


def result_files_for(script: Path, results_root: Path) -> list[Path]:
    """All raw result files (any model dir) for this script, e.g.
    results/raw/misleading_046.json, results/facebook_cwm/raw/misleading_046.json."""
    name = f"{script.parent.name}_{script.stem}.json"
    return sorted(results_root.rglob(f"raw/{name}"))


def check_ground_truth(script: Path, results_root: Path) -> str | None:
    """Check stderr from any existing sandbox result for this script.

    Result files come in two schemas: the full comparison shape written by
    rescore.py (`{"raw": {"actual": {"stderr": ...}}}`), and a flat shape
    (`{"stderr": ...}`) written directly as the sandbox's raw output. Handle
    both so neither is silently skipped.
    """
    for result_file in result_files_for(script, results_root):
        try:
            data = json.loads(result_file.read_text())
        except (json.JSONDecodeError, OSError):
            continue
        actual = data.get("raw", {}).get("actual") if "raw" in data else data
        stderr = (actual or {}).get("stderr", "")
        if stderr and _has_error_marker(stderr):
            return stderr.strip()
    return None


def check_local_execution(script: Path) -> str | None:
    """Actually run a script with no prior result on record."""
    try:
        proc = subprocess.run(
            ["bash", str(script)],
            capture_output=True, text=True, timeout=_LOCAL_EXEC_TIMEOUT,
        )
    except subprocess.TimeoutExpired:
        return None  # timing out isn't a syntax/missing-command error
    if proc.stderr and _has_error_marker(proc.stderr):
        return proc.stderr.strip()
    return None


def main() -> int:
    args = parse_args()
    scripts_dir = Path(args.scripts)
    results_root = Path(args.results_root)

    if not scripts_dir.is_dir():
        print(f"Error: {scripts_dir} does not exist", file=sys.stderr)
        return 1

    flagged: list[tuple[Path, str]] = []
    for script in sorted(scripts_dir.glob("*/*.sh")):
        error = check_empty(script) or check_syntax(script)
        if error is None:
            has_results = bool(result_files_for(script, results_root))
            error = check_ground_truth(script, results_root) if has_results else check_local_execution(script)
        if error:
            flagged.append((script, error))

    if not flagged:
        print("No erroring scripts found.")
        return 0

    print(f"Found {len(flagged)} erroring script(s):\n")
    for script, error in flagged:
        status = "WOULD DELETE" if args.dry_run else "DELETED"
        print(f"  {status}: {script}  [{error.splitlines()[0][:120]}]")
    print()

    deleted_scripts = 0
    deleted_results = 0

    for script, _ in flagged:
        if not args.dry_run:
            script.unlink()
        deleted_scripts += 1

        for result_file in result_files_for(script, results_root):
            if not args.dry_run:
                result_file.unlink()
            deleted_results += 1

    verb = "Would delete" if args.dry_run else "Deleted"
    print(f"{verb} {deleted_scripts} script(s), {deleted_results} result file(s)")
    return 0


if __name__ == "__main__":
    sys.exit(main())

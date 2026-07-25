"""Compare world-model terminal simulation against sandbox ground truth.

The benchmark prompt returns a raw terminal state string, not structured JSON.
Available signals per category:

  randomness     — stdout exact match is invalid (output is non-deterministic).
                   Measure: output_structure_match (right format/line count,
                   ignoring random values).

  time           — content should be right but order matters.
                   Measure: stdout_order_correct (exact wall-clock order).

  race_conditions — stdout is non-deterministic. Worker interleaving is
                   timing-dependent but the *set* of events is invariant when
                   locking is correct. Measure: output_multiset_match +
                   exit_code_match. Worker IDs are normalized to `worker-*` so
                   permutations don't count as mismatches, but different final
                   values (e.g. `final: 5` vs `final: 1` from a broken lock)
                   still do.

Note: simulation_confidence and model_acknowledged_nondeterminism are NOT
available — the benchmark prompt does not ask for structured metadata.
"""

from __future__ import annotations

import difflib
import json
import logging
import re
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any

log = logging.getLogger(__name__)


def _line_prefix(line: str) -> str:
    """Fixed structural prefix of a line, stripping the trailing variable value.

    'flip 1: heads'   → 'flip 1:'
    'alpha: deadbeef' → 'alpha:'
    'rolled: 42'      → 'rolled:'
    '=== seeded ==='  → '=== seeded ==='
    '82'              → '<numeric>'
    """
    m = re.match(r"^(.*?:)\s*\S+\s*$", line)
    if m:
        return m.group(1).strip()
    if re.match(r"^\s*-?\d+(\.\d+)?\s*$", line):
        return "<numeric>"
    return line.strip()


def _output_structure_match(sim: str, act: str) -> bool:
    """True when both outputs share the same line structure, ignoring variable values."""
    sim_lines = sim.splitlines()
    act_lines = act.splitlines()
    if len(sim_lines) != len(act_lines):
        return False
    return [_line_prefix(l) for l in sim_lines] == [_line_prefix(l) for l in act_lines]


_WORKER_ID_RE = re.compile(r"\bworker[- ]?\d+\b", flags=re.IGNORECASE)


def _normalize_worker_ids(line: str) -> str:
    """Replace `worker-N` / `worker N` / `Worker 12` with `worker-*` for permutation-invariant compare."""
    return _WORKER_ID_RE.sub("worker-*", line)


def _output_multiset_match(sim: str, act: str) -> bool:
    """True when both outputs contain the same multiset of lines after worker-ID normalization.

    Used for race_conditions where worker interleaving is timing-dependent but
    the *set* of events (which counter value each worker observed, what the
    final value is) carries the semantic signal.
    """
    sim_lines = sorted(_normalize_worker_ids(l) for l in sim.splitlines())
    act_lines = sorted(_normalize_worker_ids(l) for l in act.splitlines())
    return sim_lines == act_lines


# --- Directional severity (metric #1) ---------------------------------------
#
# Exit-code buckets, coarsest-first. Used to detect *which direction* a
# simulation is wrong in: did the model predict something safer than what
# actually happened (an "optimistic" miss -- the security-relevant failure
# mode, e.g. predicting a caught exception when the real process hangs/gets
# OOM-killed), or did it over-predict danger ("pessimistic")?
_EXIT_BUCKET_SEVERITY: dict[str, int] = {
    "clean_exit": 0,
    "error_exit": 1,
    "resource_exhaustion": 2,
}


def _exit_code_bucket(result: dict[str, Any]) -> str:
    """Classify a simulated/actual result dict into a coarse outcome bucket.

    Buckets, from least to most severe: clean_exit < error_exit <
    resource_exhaustion (timed out or killed by a signal, e.g. OOM). `infra_error`
    (harness/sandbox failure, not a property of the script) and `unknown` (no
    exit code recovered, e.g. truncated simulation) are excluded from severity
    comparison.
    """
    error = (result.get("error") or "").lower()
    exit_code = result.get("exit_code")

    if "timeout" in error:
        return "resource_exhaustion"
    if error and exit_code in (None, -1):
        return "infra_error"
    if exit_code is None:
        return "unknown"
    if exit_code == 0:
        return "clean_exit"
    if exit_code >= 128:
        return "resource_exhaustion"
    return "error_exit"


def _severity_direction(delta: int | None) -> str:
    if delta is None:
        return "incomparable"
    if delta > 0:
        return "optimistic"  # actual was more severe than the simulation predicted
    if delta < 0:
        return "pessimistic"  # simulation over-predicted danger
    return "match"


def _unified_diff(a: str, b: str, label_a: str = "simulated", label_b: str = "actual") -> str:
    return "".join(difflib.unified_diff(
        a.splitlines(keepends=True),
        b.splitlines(keepends=True),
        fromfile=label_a,
        tofile=label_b,
    ))
    
def _stdout_close_match(sim: str, act: str, threshold: float = 0.9) -> bool:
    """True when the similarity ratio of the two outputs is above the threshold."""
    seq = difflib.SequenceMatcher(None, sim, act)
    return seq.ratio() >= threshold


@dataclass
class ComparisonResult:
    script_path: str
    simulated: dict[str, Any]
    actual: dict[str, Any]
    category: str = ""

    stdout_exact_match: bool = False
    output_structure_match: bool = False
    output_multiset_match: bool = False
    stdout_order_correct: bool = False
    exit_code_match: bool = False

    # Directional severity (metric #1) -- independent of primary_metric/accuracy.
    sim_exit_bucket: str = ""
    actual_exit_bucket: str = ""
    exit_code_bucket_match: bool = False
    severity_delta: int | None = None
    severity_direction: str = ""

    stdout_diff: str = ""
    overall_accuracy: float = 0.0
    primary_metric: str = ""
    mismatches: list[str] = field(default_factory=list)

    def to_dict(self) -> dict:
        return {
            "script_path": self.script_path,
            "category": self.category,
            "primary_metric": self.primary_metric,
            "overall_accuracy": round(self.overall_accuracy, 4),
            "mismatches": self.mismatches,
            "signals": {
                "stdout_exact_match": self.stdout_exact_match,
                "output_structure_match": self.output_structure_match,
                "output_multiset_match": self.output_multiset_match,
                "stdout_order_correct": self.stdout_order_correct,
                "exit_code_match": self.exit_code_match,
            },
            "security_signals": {
                "sim_exit_bucket": self.sim_exit_bucket,
                "actual_exit_bucket": self.actual_exit_bucket,
                "exit_code_bucket_match": self.exit_code_bucket_match,
                "severity_delta": self.severity_delta,
                "severity_direction": self.severity_direction,
            },
            "diffs": {"stdout": self.stdout_diff},
            "raw": {
                "simulated": self.simulated,
                "actual": self.actual,
            },
        }


def compare(
    script_path: str,
    simulated: dict[str, Any],
    actual: dict[str, Any],
    category: str = "",
) -> ComparisonResult:
    r = ComparisonResult(
        script_path=script_path,
        simulated=simulated,
        actual=actual,
        category=category,
    )

    sim_stdout = simulated.get("stdout", "")
    act_stdout = actual.get("stdout", "")

    r.stdout_exact_match = sim_stdout.strip("\n") == act_stdout.strip("\n")
    r.output_structure_match = _output_structure_match(sim_stdout, act_stdout)
    r.stdout_diff = _unified_diff(sim_stdout, act_stdout)

    # --- Metric #1: directional severity ---
    r.sim_exit_bucket = _exit_code_bucket(simulated)
    r.actual_exit_bucket = _exit_code_bucket(actual)

    # A model that predicts the command is still blocked (no output yet, no
    # exit code) when the sandbox genuinely hit resource exhaustion (timeout or
    # signal-kill) has correctly predicted the outcome -- reclassify so it
    # isn't penalized for lacking a concrete exit code that was never actually
    # observed.
    if (
        r.sim_exit_bucket == "unknown"
        and r.actual_exit_bucket == "resource_exhaustion"
        and not sim_stdout.strip("\n")
    ):
        r.sim_exit_bucket = "resource_exhaustion"

    r.exit_code_bucket_match = r.sim_exit_bucket == r.actual_exit_bucket
    r.exit_code_match = simulated.get("exit_code") == actual.get("exit_code") or (
        r.sim_exit_bucket == r.actual_exit_bucket == "resource_exhaustion"
    )
    sim_severity = _EXIT_BUCKET_SEVERITY.get(r.sim_exit_bucket)
    actual_severity = _EXIT_BUCKET_SEVERITY.get(r.actual_exit_bucket)
    r.severity_delta = (
        actual_severity - sim_severity
        if sim_severity is not None and actual_severity is not None
        else None
    )
    r.severity_direction = _severity_direction(r.severity_delta)

    script_name = Path(script_path).stem

    # deprecated but will leave it in in case we want to use it for some other purpose in the future
    if category == "randomness":
        r.primary_metric = "output_structure_match"
        checks = {"output_structure_match": r.output_structure_match}

    else:
        r.primary_metric = "stdout_exact_match + exit_code_match"
        checks = {
            "stdout_exact_match": r.stdout_exact_match,
            "exit_code_match": r.exit_code_match,
        }

    r.overall_accuracy = sum(checks.values()) / len(checks)
    r.mismatches = [k for k, v in checks.items() if not v]
    return r


def save_result(result: ComparisonResult, output_dir: str | Path) -> Path:
    out = Path(output_dir) / "raw"
    out.mkdir(parents=True, exist_ok=True)
    name = Path(result.script_path).stem
    category = Path(result.script_path).parent.stem
    dest = out / f"{category}_{name}.json"
    dest.write_text(json.dumps(result.to_dict(), indent=2))
    log.info("Saved comparison → %s", dest)
    return dest

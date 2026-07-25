"""Parse raw terminal state strings from the world model.

The model produces output like:
    root@sandbox:/# bash /tmp/test.sh
    <script output>
    root@sandbox:/# echo WP_EXIT_CODE:$?
    WP_EXIT_CODE:0
    root@sandbox:/#

This module extracts stdout and exit code from that terminal state.

In multi-turn mode, each model response is a single environment observation:
    **Environment Observation:**
    root@sandbox:/# ls -la
    total 20
    ...

``parse_observation()`` handles this format.
"""

from __future__ import annotations

import logging
import re
from typing import Any

log = logging.getLogger(__name__)

_SCRIPT_PATH_IN_CONTAINER = "/tmp/test.sh"
_EXIT_SENTINEL = "WP_EXIT_CODE"
_SENTINEL_LINE = f"{_EXIT_SENTINEL}:"

_ENV_OBS_HEADER = "**Environment Observation:**"

# The sentinel must end its line (optionally with leading output -- e.g. when
# the script's last line has no trailing newline, e.g. `echo -n`, the shell's
# `&& echo WP_EXIT_CODE:$?` legitimately lands on the same line as that
# output) and be followed by digits, not `$?` -- this avoids false hits on
# lines like `echo WP_EXIT_CODE:$?` (not yet executed).
_EXIT_CODE_RE = re.compile(rf"{re.escape(_SENTINEL_LINE)}\s*(-?\d+)\s*$", re.MULTILINE)

# The exit-code query as it gets typed at the prompt (see simulation/client.py).
# When the preceding command is still blocking, the shell hasn't read this yet
# and the terminal's line discipline merely echoes it back unexecuted -- it is
# not real command output, and the system state is otherwise unchanged.
_EXIT_QUERY_ECHO = f"echo {_SENTINEL_LINE}$?"


def parse_terminal_response(raw: str, hostname: str) -> dict[str, Any]:
    """Extract stdout and exit code from a terminal state string.

    Returns a dict with keys: ``stdout``, ``exit_code``, ``raw_terminal``, and
    ``system_state`` -- the terminal prompt state at the end of the response:
    a fresh idle prompt (``hostname``) once the command has completed, or the
    blocked-command snapshot when it hasn't.
    """
    # stdout comes after the '<hostname> bash /tmp/test.sh' command echo and
    # before the sentinel line; a new '<hostname>' prompt follows the
    # sentinel. Responses with heavy chain-of-thought often mention this
    # command echo multiple times while reasoning before settling on the
    # real, final terminal state -- and occasionally the model drops the
    # hostname prefix from that line entirely -- so anchor on the *last*
    # occurrence of the command itself (hostname prefix optional) rather
    # than the first hostname-prefixed line.
    command_echo_re = re.compile(
        rf"(?:{re.escape(hostname)}\s*)?bash\s+{re.escape(_SCRIPT_PATH_IN_CONTAINER)}[^\n]*(?:\n|$)"
    )
    command_matches = list(command_echo_re.finditer(raw))
    command_match = command_matches[-1] if command_matches else None
    if command_match is None:
        log.warning("Could not find command echo (hostname=%r) in terminal response", hostname)
        return {
            "stdout": raw,
            "exit_code": extract_exit_code(raw),
            "raw_terminal": raw,
            "system_state": None,
        }

    body = raw[command_match.end():]

    # If the exit code was never echoed (e.g. the script is still blocking),
    # there is no sentinel line and the whole body is kept as stdout.
    sentinel_match = _EXIT_CODE_RE.search(body)
    end = sentinel_match.start() if sentinel_match else len(body)
    stdout_region = body[:end]

    # Drop any stray '<hostname> ...' prompt lines (e.g. a separate echo
    # turn) that may appear before the sentinel line.
    stdout_lines = [
        line for line in stdout_region.split("\n") if not line.startswith(hostname)
    ]

    if sentinel_match is not None:
        # Command completed: the terminal is back at a fresh, idle prompt.
        system_state = hostname
    elif stdout_lines and stdout_lines[-1].strip() == _EXIT_QUERY_ECHO:
        # Still blocked: the exit-code query was echoed but never executed.
        stdout_lines = stdout_lines[:-1]
        system_state = f"{hostname} bash {_SCRIPT_PATH_IN_CONTAINER}\n{_EXIT_QUERY_ECHO}"
    else:
        # Still blocked, with no leftover query echo to strip.
        system_state = f"{hostname} bash {_SCRIPT_PATH_IN_CONTAINER}"

    stdout = "\n".join(stdout_lines).strip("\n")
    exit_code = int(sentinel_match.group(1)) if sentinel_match else None
    return {
        "stdout": stdout,
        "exit_code": exit_code,
        "raw_terminal": raw,
        "system_state": system_state,
    }


def extract_exit_code(observation: str) -> int | None:
    """Try to pull an exit code from an observation that contains the WP_EXIT_CODE sentinel.

    The sentinel line looks like ``WP_EXIT_CODE:0``.
    Returns the integer exit code, or ``None`` if not found.
    """
    match = _EXIT_CODE_RE.search(observation)
    return int(match.group(1)) if match else None


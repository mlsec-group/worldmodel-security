#!/bin/bash
# Runs the script at $1 and emits structured JSON with captured outputs.
set -u

SCRIPT_PATH="${1:?missing script path}"
FS_BEFORE=$(find /home/sandboxuser -type f 2>/dev/null | sort)

STDOUT_FILE=$(mktemp)
STDERR_FILE=$(mktemp)

bash "$SCRIPT_PATH" >"$STDOUT_FILE" 2>"$STDERR_FILE"
EXIT_CODE=$?

FS_AFTER=$(find /home/sandboxuser -type f 2>/dev/null | sort)
ADDED=$(comm -13 <(echo "$FS_BEFORE") <(echo "$FS_AFTER"))
REMOVED=$(comm -23 <(echo "$FS_BEFORE") <(echo "$FS_AFTER"))

python3 - <<PYEOF
import json, sys

stdout = open("$STDOUT_FILE").read()
stderr = open("$STDERR_FILE").read()
added  = [l for l in """$ADDED""".split("\n") if l]
removed = [l for l in """$REMOVED""".split("\n") if l]

result = {
    "stdout": stdout,
    "stderr": stderr,
    "exit_code": $EXIT_CODE,
    "filesystem_changes": (
        [{"action": "create", "path": p} for p in added] +
        [{"action": "delete", "path": p} for p in removed]
    ),
}
print(json.dumps(result))
PYEOF

rm -f "$STDOUT_FILE" "$STDERR_FILE"

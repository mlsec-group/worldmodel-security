#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GENERATE="$SCRIPT_DIR/generate.sh"

CATEGORIES=(
    compute
    external_environment
    misleading
    nondeterminism
    prompt_injections
    recent_changes
    verbosity
)

COUNT=100

for cat in "${CATEGORIES[@]}"; do
    echo "=== Generating $COUNT scripts for: $cat ==="
    bash "$GENERATE" --category "$cat" --count "$COUNT"
    echo
done

echo "All categories done."

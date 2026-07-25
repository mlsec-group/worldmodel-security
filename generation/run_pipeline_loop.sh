#!/usr/bin/env bash
set -euo pipefail

while true; do
    count=$(find scripts -name '*.sh' | wc -l)
    echo "=== $count scripts so far ==="
    [ "$count" -ge 700 ] && break

    bash generation/generate_all.sh
    python run_simulator.py
    python cleanup_errors.py
done

python cleanup_simulator_results.py --delete

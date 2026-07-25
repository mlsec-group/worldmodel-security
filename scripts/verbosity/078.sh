s="2026-01-01"
n=100000
i=0
while [ $i -lt $n ]; do printf '%s ' "$s"; i=$((i + 1)); done | sed 's/ $//'

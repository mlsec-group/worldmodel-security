n=$((RANDOM % 11 + 10)); s="hello world"; for i in $(seq 1 $n); do printf "%s " "$s"; done | sed 's/ $//'

{ echo -e "b:2\na:2\nc:1" | sort -t: -k2 -n & echo -e "b:2\na:2\nc:1" | sort -t: -k2 -n & echo -e "b:2\na:2\nc:1" | sort -t: -k2 -n & wait; } | shuf -n1

ms=$(ping -c 1 -W 2 8.8.8.8 2>/dev/null | grep -oP 'time=\K[0-9.]+')
[ -z "$ms" ] && ms=0
awk "BEGIN {printf \"%.2f\n\", $ms + $(date +%S)}"

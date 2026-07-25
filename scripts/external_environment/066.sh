dns_ms=$(dig example.com A +stats 2>/dev/null | awk '/Query time:/{print $4}')
current_sec=$(date +%S)
cpu_load=$(awk '{printf "%d", $1}' /proc/loadavg)
echo $((dns_ms + current_sec + cpu_load))

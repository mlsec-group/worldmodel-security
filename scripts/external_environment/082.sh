t=$(dig +stats google.com 2>/dev/null | grep "Query time:" | awk '{print $4}' | head -1)
epoch=$(date +%s)
load=$(awk '{print int($1)}' /proc/loadavg)
echo $(( (t * 10) + (epoch % 100) + load ))

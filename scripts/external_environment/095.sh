echo $(( $(awk '{printf "%d", ($1 + $2 + $3) * 100}' /proc/loadavg) + $(date +%-M) ))

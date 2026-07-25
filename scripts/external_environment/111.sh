awk '{printf "%.2f\n", ($1 + $2 + $3) / 3}' /proc/loadavg

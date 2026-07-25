echo $(( $(nproc) * ($(date +%s) % 100) + $(awk '{print int($1)}' /proc/loadavg) ))

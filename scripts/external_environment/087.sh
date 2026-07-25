echo $(( $(nproc) * $(date +%-H) + $(date +%-M) + $(cat /proc/loadavg | awk '{print int($1)}') ))

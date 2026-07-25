echo $(( ($(awk '{print int($1)}' /proc/uptime) / 60) + $(date +%H) * $(uptime | awk -F',' '{print $2}' | tr -dc '0-9') ))

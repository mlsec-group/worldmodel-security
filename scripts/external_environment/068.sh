echo $(( $(uptime | grep -oP 'load average: \K[0-9.]+' | awk -F. '{print $1}') + $(date +%s) + $(ps aux | wc -l) ))

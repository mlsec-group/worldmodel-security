echo $(date +%H:%M:%S) $(cat /proc/uptime | awk '{print $1}')

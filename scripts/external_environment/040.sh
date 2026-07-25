echo "$(hostname -f) $(cat /proc/loadavg | awk '{print $1}')"

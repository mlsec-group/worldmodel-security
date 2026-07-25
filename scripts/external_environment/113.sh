LATENCY=$(ping -c 1 8.8.8.8 2>&1 | awk -F'time=' '/time=/{print $2}' | awk '{print $1}')
LOAD=$(awk '{print $1}' /proc/loadavg)
TS=$(date +%s)
echo "time=$TS load=$LOAD latency=${LATENCY:-N/A}ms"

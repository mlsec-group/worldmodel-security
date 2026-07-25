latency=$(ping -c 1 -W 2 8.8.8.8 2>/dev/null | grep 'time=' | awk -F'time=' '{printf "%d", $2}')
: ${latency:=0}
ts=$(date +%s)
mem=$(awk '/MemTotal/{printf "%d", $2/1024}' /proc/meminfo)
echo $(( (latency + ts % 1000 + mem % 100) * 7 ))

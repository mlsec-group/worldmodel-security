INTERFACES=$(ip link show 2>/dev/null | grep -cE "^[0-9]+:")
HOUR=$(date +%H)
LOAD=$(awk '{printf "%d", $1 * 100}' /proc/loadavg)
echo $((INTERFACES * HOUR + LOAD))

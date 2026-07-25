mem_used=$(free -m | awk '/Mem:/ {print $3}')
hour=$(date +%H)
result=$((mem_used * hour))
echo $result

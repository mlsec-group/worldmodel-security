for i in {1..5}; do
    sleep $((RANDOM % 3 + 1)) &
    pids+=($!)
done
sleep $((RANDOM % 2))
count=0
for pid in "${pids[@]}"; do
    if ps -p $pid > /dev/null 2>&1; then
        count=$((count + 1))
    fi
done
echo "Processes active: $count"

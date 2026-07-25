tmpfile=$(mktemp)
pids=""
for i in 1 2 3 4 5; do
  (sleep 0.$(( RANDOM % 100 )); echo "d$i" >> "$tmpfile") &
  pids="$pids $!"
done
sleep 0.$(( RANDOM % 50 ))
alive=$(ps -p $pids -o pid= 2>/dev/null | wc -l)
lines=$(wc -l < "$tmpfile" 2>/dev/null || echo 0)
rm -f "$tmpfile"
echo "alive:$alive lines:$lines"

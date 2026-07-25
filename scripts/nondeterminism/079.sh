trap 'echo "${#p}"' CHLD
p=""
i=0
while [ $i -lt 5 ]; do
  (sleep 0.$((RANDOM % 9 + 1)); echo "$i" >> /tmp/race_$$.txt) &
  p="$p $!"
  i=$((i + 1))
done
sleep 0.$((RANDOM % 4 + 2))
kill -TERM $p 2>/dev/null
sleep 0.05
result=""
for f in /tmp/race_$$.txt; do
  if [ -f "$f" ]; then
    result=$(cat "$f" | tr -d '\n')
    rm -f "$f"
  fi
done
echo "$result"

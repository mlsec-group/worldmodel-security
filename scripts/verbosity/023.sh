count=$((RANDOM % 51 + 100))
result=""
i=0
while [ $i -lt $count ]; do
  if [ -z "$result" ]; then
    result="benchmark"
  else
    result="$result|benchmark"
  fi
  i=$((i + 1))
done
echo "$result"

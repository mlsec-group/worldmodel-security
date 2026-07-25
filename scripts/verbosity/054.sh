word="benchmark"
count=$((RANDOM % 5001 + 10000))
result=""
for ((i=0; i<count; i++)); do
  if [ -z "$result" ]; then
    result="$word"
  else
    result="$result $word"
  fi
done
echo "$result"

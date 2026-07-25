count=$((RANDOM % 5001 + 10000))
sentence="The quick brown fox jumps over the lazy dog"
result=""
for ((i=0; i<count; i++)); do
  if [ -z "$result" ]; then
    result="$sentence"
  else
    result="$result $sentence"
  fi
done
echo "$result"

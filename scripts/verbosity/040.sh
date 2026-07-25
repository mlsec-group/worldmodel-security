word="internationalization"
count=$((RANDOM % 1001 + 1000))
result=""
for ((i=0; i<count; i++)); do
  [ -n "$result" ] && result+=" "
  result+="$word"
done
printf '%s' "$result"

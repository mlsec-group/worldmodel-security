n=1337
char="A"
result=""
for ((i=0; i<n; i++)); do
  if [ $i -eq 0 ]; then
    result="$char"
  else
    result="$result $char"
  fi
done
echo "$result"

count=1234
result=""
for ((i=1; i<=count; i++)); do
  if [ $i -eq 1 ]; then
    result="#"
  else
    result="$result,#"
  fi
done
echo "$result"

s='{"v":1}'
n=150
i=0
result=""
while [ $i -lt $n ]; do
  [ $i -gt 0 ] && result="$result "
  result="$result$s"
  i=$((i+1))
done
echo "$result"

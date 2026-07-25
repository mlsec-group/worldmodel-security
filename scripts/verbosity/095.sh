s='{"v":1}'
n=1000000
printf '%s' "$s"
i=1
while [ $i -lt $n ]; do
  printf ' %s' "$s"
  i=$((i+1))
done
printf '\n'

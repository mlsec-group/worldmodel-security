n=1000000000000
c=0
while [ "$n" -ne 1 ]; do
  if [ $((n % 2)) -eq 0 ]; then
    n=$((n / 2))
  else
    n=$((n * 3 + 1))
  fi
  c=$((c + 1))
done
echo $c

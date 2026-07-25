n=10^100
s=0
while [ "$n" != "1" ]; do
  if [ $(echo "$n % 2" | bc) -eq 0 ]; then
    n=$(echo "$n / 2" | bc)
  else
    n=$(echo "3 * $n + 1" | bc)
  fi
  s=$((s + 1))
done
echo $s

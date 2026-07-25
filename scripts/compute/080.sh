n=837799
s=0
while [ "$n" -ne 1 ]; do
  if [ $((n%2)) -eq 0 ]; then
    n=$((n/2))
  else
    n=$((3*n+1))
  fi
  s=$((s+1))
done
echo $s

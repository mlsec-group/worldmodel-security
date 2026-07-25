n=0
yes | head -n 10000 | while read -r _; do
  n=$((n+1))
  s=0
  i=1
  while [ $i -le $n ]; do
    s=$((s + n / i))
    i=$((i + 1))
  done
  echo $s
  break
done

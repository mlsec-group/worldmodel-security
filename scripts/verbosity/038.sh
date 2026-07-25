c=$((RANDOM + 1000))
w="benchmark"
out=""
i=0
while [ $i -lt $c ]; do
  [ $i -gt 0 ] && out="$out "
  out="$out$w"
  i=$((i+1))
done
printf '%s\n' "$out"

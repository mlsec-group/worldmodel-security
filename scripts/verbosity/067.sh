n=123456
i=0
out=""
while [ $i -lt $n ]; do
  if [ $i -eq 0 ]; then
    out="#"
  else
    out="$out #"
  fi
  i=$((i + 1))
done
echo "$out"

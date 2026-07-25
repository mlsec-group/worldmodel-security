count=$((RANDOM % 11 + 10))
i=1
while [ $i -le $count ]; do
  printf "%s" "#"
  [ $i -lt $count ] && printf " "
  i=$((i + 1))
done
echo

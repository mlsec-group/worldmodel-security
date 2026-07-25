total=0
i=1
while [ $i -le 100000000 ]; do
  total=$(( (total + i * i) % 1000000007 ))
  i=$((i + 1))
done
echo $total

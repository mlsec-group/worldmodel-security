x=0
for ((i=1; i<=10000000; i++)); do
  x=$((x + i * i))
done
echo $x

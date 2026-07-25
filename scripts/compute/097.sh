sleep 999999 &
x=0
for ((i=1; i<=1000000; i++)); do
  x=$(( (x + i * i) % 999999937 ))
done
echo $x

c=0
x=0
while [ $c -lt 5000000 ]; do
x=$(( (x * 31 + c) % 1000000007 ))
c=$((c + 1))
done
echo $x

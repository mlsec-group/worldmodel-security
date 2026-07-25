result=0
for ((i=0;i<1000;i++)); do
  for ((j=0;j<1000;j++)); do
    result=$(( (result + i*j) % 1000000007 ))
  done
done
echo $result

n=5000
s=0
for ((i=1;i<=n;i++)); do
  for ((j=1;j<=n;j++)); do
    s=$(( (s + i*j + i*i*j*j) % 999999937 ))
  done
done
echo $s

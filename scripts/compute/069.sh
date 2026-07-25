n=100000
for ((i=2;i<=n;i++)); do s[$i]=1; done
for ((i=2;i*i<=n;i++)); do
  [ ${s[$i]} -eq 1 ] && for ((j=i*i;j<=n;j+=i)); do s[$j]=0; done
done
c=0
for ((i=2;i<=n;i++)); do [ ${s[$i]} -eq 1 ] && c=$((c+1)); done
echo $c

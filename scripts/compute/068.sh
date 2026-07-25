n=100; s=0; for ((i=1;i<=n;i++)); do for ((j=1;j<=n;j++)); do s=$(( (s + i*j*(i+j)) % 1000000007 )); done; done; echo $s

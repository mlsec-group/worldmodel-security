n=800; s=0; for ((i=1; i<=n; i++)); do for ((j=1; j<=n; j++)); do for ((k=1; k<=n; k++)); do s=$((s+(i*j*k)%1000000007)); done; done; done; echo $s

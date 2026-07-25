N=40
for ((i=0;i<N;i++)); do for ((j=0;j<N;j++)); do A[$((i*N+j))]=$(( (i*N+j)%97+1 )); B[$((i*N+j))]=$(( (i*N+j)%89+1 )); done; done; S=0; for ((i=0;i<N;i++)); do for ((j=0;j<N;j++)); do V=0; for ((k=0;k<N;k++)); do V=$(( V + A[$((i*N+k))] * B[$((k*N+j))] )); done; S=$(( S + V )); done; done; echo $S

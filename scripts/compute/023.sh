for i in $(seq 1 50000); do n=$i; c=0; while [ "$n" -ne 1 ]; do ((n%2==0)) && n=$((n/2)) || n=$((3*n+1)); ((c++)); done; s=$((s+c)); done; echo $s

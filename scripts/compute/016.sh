n=0; while [ $(($n * $n % 1000003)) -ne 0 ]; do n=$((n+1)); done; echo $n

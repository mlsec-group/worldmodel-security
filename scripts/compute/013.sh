n=0; i=0; while [ $i -lt 5000 ]; do n=$(((n * 3 + 7) % 999983)); i=$((i + 1)); done; echo $n

timeout 900 bash -c 's=0; i=1; while [ $i -le 5000000 ]; do s=$(( (s + i*i + i) % 1000000007 )); i=$((i+1)); done; echo $s'

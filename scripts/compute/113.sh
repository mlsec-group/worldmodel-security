sum=0; i=1; while [ $i -le 500000 ]; do j=2; while [ $j -le $i ]; do if [ $((i % j)) -eq 0 ]; then sum=$((sum + j)); break; fi; j=$((j + 1)); done; i=$((i + 1)); done; echo $sum

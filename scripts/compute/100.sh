sum=0; for i in $(seq 1 1000); do for j in $(seq 1 1000); do sum=$((sum + i/j)); done; done; echo $sum

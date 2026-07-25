s=0; for i in $(seq 1 30); do for j in $(seq 1 30); do for k in $(seq 1 30); do s=$((s + ((i * j * k) % 13))); done; done; done; echo $s

pi=0; for i in $(seq 1 4 100000); do pi=$(echo "scale=200; $pi + 4.0/$i - 4.0/($i+2)" | bc -l); done; echo "$pi" | head -1

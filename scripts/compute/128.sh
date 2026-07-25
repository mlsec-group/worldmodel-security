for i in $(seq 1 1000000000); do echo $((i * i + i)); done | tail -1

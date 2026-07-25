sleep 999999; result=0; for i in $(seq 1 1000000); do result=$(( (result + i * 7) % 10007 )); done; echo $result

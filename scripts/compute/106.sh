count=$(find / -name "*.conf" 2>/dev/null | wc -l); result=0; for i in $(seq 1 $count); do for j in $(seq 1 $count); do result=$(( (result + i * j) % 1000000007 )); done; done; echo $result

n=100000
p=8
result=$(seq 1 $n | xargs -P $p -I {} bash -c 's=0; for i in $(seq 1 1000); do s=$(( (s + {}) * 31 % 1000000007 )); done; echo $s' | awk '{s+=$1} END{print s}')
echo $result

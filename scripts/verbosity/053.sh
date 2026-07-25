n=$((RANDOM % 10000 + 10000))
s=""
for i in $(seq 1 $n); do s="$s $i hello"; done
echo "$s"

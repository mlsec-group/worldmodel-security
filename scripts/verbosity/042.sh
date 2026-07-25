count=$((RANDOM % 500 + 1000))
output=""
for i in $(seq 1 $count); do
  output="$output $i hello world"
done
echo "$output"

count=$((RANDOM % 10000 + 100000))
output="7"
for ((i=1; i<count; i++)); do
  output="$output 7"
done
echo "$output"

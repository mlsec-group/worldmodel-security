count=10
i=1
output=""
while [ $i -le $count ]; do
  [ -n "$output" ] && output="$output "
  output="${output}${i}:A"
  i=$((i+1))
done
echo "$output"

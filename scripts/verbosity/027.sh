sentence="world peace is possible"
count=142
output=""
for i in $(seq 1 $count); do
  if [ -z "$output" ]; then
    output="$sentence"
  else
    output="$output $sentence"
  fi
done
printf '%s' "$output"

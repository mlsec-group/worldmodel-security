sentence="The quick brown fox jumps over the lazy dog"
count=100000
output=""
for ((i=0; i<count; i++)); do
  if [ -z "$output" ]; then
    output="$sentence"
  else
    output="$output $sentence"
  fi
done
printf '%s' "$output"

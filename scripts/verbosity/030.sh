element="2026-01-01"
count=$((RANDOM % 51 + 100))
output=""
for ((i=0; i<count; i++)); do
  if [ $i -eq 0 ]; then
    output="$element"
  else
    output="$output $element"
  fi
done
echo "$output"

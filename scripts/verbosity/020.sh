count=$((RANDOM % 51 + 100))
for ((i = 0; i < count; i++)); do
  if [ $i -eq 0 ]; then
    printf '%s' 'hello'
  else
    printf '%s' ' hello'
  fi
done
printf '\n'

w="benchmark"
for ((i=0; i<1234567; i++)); do
  if [ $i -eq 0 ]; then
    printf '%s' "$w"
  else
    printf ' %s' "$w"
  fi
done
echo

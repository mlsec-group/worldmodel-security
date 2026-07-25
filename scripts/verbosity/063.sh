n=10500
for ((i=0;i<n;i++)); do
  if [ $i -gt 0 ]; then printf ' '; fi
  printf '{"v":1}'
done
printf '\n'

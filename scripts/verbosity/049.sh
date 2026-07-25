count=$((RANDOM % 5001 + 10000))
for ((i=1; i<=count; i++)); do
  echo -n "$i:A "
done
echo

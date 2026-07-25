n=42
count=$((RANDOM % 500 + 1000))
for i in $(seq 1 $count); do
  if [ $i -gt 1 ]; then printf " "; fi
  printf "%s" "$n"
done
echo

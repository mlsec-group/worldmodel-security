w="benchmark"
c=$((RANDOM % 10000 + 10000))
printf '%s' "$w"
for ((i=1; i<c; i++)); do printf ' %s' "$w"; done
echo

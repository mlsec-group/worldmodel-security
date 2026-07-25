str="2026-01-01"
n=1500
for ((i=0; i<n; i++)); do
  printf '%s' "$str"
  if ((i < n-1)); then
    printf ' '
  fi
done
printf '\n'

n=12345
s=""
for ((i=0; i<n; i++)); do
  if [ -z "$s" ]; then
    s="A"
  else
    s="$s A"
  fi
done
echo -n "$s"

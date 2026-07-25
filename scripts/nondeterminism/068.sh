f=$(mktemp)
for i in 1 2 3 4 5; do
  ( sleep $((RANDOM % 3)) && echo -n $((RANDOM % 10)) >> "$f" ) &
done
wait
cat "$f"
rm -f "$f"

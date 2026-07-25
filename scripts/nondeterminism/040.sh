f=$(mktemp)
for i in $(seq 1 10); do
  (sleep 0.$(( RANDOM % 10 )); echo -n "$i") >> "$f" &
done
wait
cat "$f"
echo
rm "$f"

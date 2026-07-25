LOCKFILE=$(mktemp)
OUTPUT=$(mktemp)
for i in 1 2 3; do
  (
    exec 200>"$LOCKFILE"
    flock 200
    sleep $((RANDOM % 3))
    echo -n "$$ " >> "$OUTPUT"
  ) &
done
wait
cat "$OUTPUT"
rm "$LOCKFILE" "$OUTPUT"

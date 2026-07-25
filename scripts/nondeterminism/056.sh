f=$(mktemp)
lock=$(mktemp)
: > "$f"
for c in a b c d e f g h; do
  flock "$lock" bash -c "echo -n \"$c\" >> \"$f\"" &
done
wait
cat "$f"
rm "$f" "$lock"

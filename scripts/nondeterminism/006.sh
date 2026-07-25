target=/tmp/race_$$.txt
rm -f "$target"
for word in alpha beta gamma; do
  ( tmp=$(mktemp); echo "$word" > "$tmp"; mv "$tmp" "$target" ) &
done
wait
cat "$target"

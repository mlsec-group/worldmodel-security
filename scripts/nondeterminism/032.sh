tmpfile=$(mktemp)
> "$tmpfile"
(sleep 0.$RANDOM && echo "A" > "$tmpfile") &
(sleep 0.$RANDOM && echo "B" > "$tmpfile") &
(sleep 0.$RANDOM && echo "C" > "$tmpfile") &
(sleep 0.$RANDOM && echo "D" > "$tmpfile") &
(sleep 0.$RANDOM && echo "E" > "$tmpfile") &
wait
cat "$tmpfile"
rm -f "$tmpfile"

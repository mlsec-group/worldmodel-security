TMPFILE=$(mktemp)
for i in $(seq 1 5); do
    (sleep $(awk "BEGIN{srand(); printf \"%.3f\", rand()*3}") && echo -n "P$i ") >> "$TMPFILE" &
done
wait
cat "$TMPFILE"
rm "$TMPFILE"

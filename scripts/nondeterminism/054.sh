TMP=$(mktemp)
LCK=$(mktemp)
: > "$TMP"
for i in $(seq 1 5); do ( flock -x 9; if [ ! -s "$TMP" ]; then echo "P$i-$$" > "$TMP"; fi ) 9>"$LCK" & sleep $((RANDOM%3)); done
wait
cat "$TMP"
rm -f "$TMP" "$LCK"

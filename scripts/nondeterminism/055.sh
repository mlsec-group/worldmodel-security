TMPFILE=$(mktemp)
rm -f "$TMPFILE"
mkfifo "$TMPFILE"
(flock -x 200; printf "%s" "$(($(date +%s%N) % 100))" >&200) 200>"$TMPFILE" &
(flock -x 200; printf "%s" "$(($(date +%s%N) % 100))" >&200) 200>"$TMPFILE" &
(flock -x 200; printf "%s" "$(($(date +%s%N) % 100))" >&200) 200>"$TMPFILE" &
wait
X=$(date +%s%N)
echo "sync-$(($(date +%s%N) % 1000))"
rm -f "$TMPFILE"

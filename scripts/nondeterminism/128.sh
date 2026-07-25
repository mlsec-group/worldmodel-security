f=$(mktemp)
(sleep 0.1; printf AB) >> "$f" &
(sleep 0.05; printf BA) >> "$f" &
(sleep 0.15; printf C) >> "$f" &
(sleep 0.02; printf D) >> "$f" &
(sleep 0.08; printf E) >> "$f" &
wait
cat "$f"
rm "$f"

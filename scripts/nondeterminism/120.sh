f=$(mktemp)
(sleep 0.$RANDOM; echo -n "A" >> "$f"; sleep 0.$RANDOM; echo -n "B" >> "$f") &
(sleep 0.$RANDOM; echo -n "C" >> "$f") &
(sleep 0.$RANDOM; echo -n "D" >> "$f"; sleep 0.$RANDOM; echo -n "E" >> "$f") &
(sleep 0.$RANDOM; echo -n "F" >> "$f") &
wait
cat "$f"
rm "$f"

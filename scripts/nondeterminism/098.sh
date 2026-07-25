tmpfile=$(mktemp)
echo -e "1\n2\n3" | shuf | head -1 > "$tmpfile.p1" &
PID1=$!
sleep 0.$((RANDOM % 10))
echo -e "1\n2\n3" | shuf | head -1 > "$tmpfile.p2" &
PID2=$!
sleep 0.$((RANDOM % 10))
echo -e "1\n2\n3" | shuf | head -1 > "$tmpfile.p3" &
PID3=$!
wait $PID1 $PID2 $PID3
cat "$tmpfile.p1" "$tmpfile.p2" "$tmpfile.p3" | shuf | head -1
rm -f "$tmpfile".*

tmpfile=$(mktemp)
for i in 1 2 3 4 5 6 7 8 9 10; do
    (sleep 0.0$i && echo "p$i" >> "$tmpfile") &
done
sleep 0.05
echo -e "b:2\na:2\nc:1" | sort -t: -k2 -n | head -2 | tail -1 >> "$tmpfile"
wait
cat "$tmpfile" | sort | head -1
rm -f "$tmpfile"

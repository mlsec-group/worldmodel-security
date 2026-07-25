tmpfile=$(mktemp)
for i in 1 2 3 4 5; do
  (sleep $(awk "BEGIN{srand(); print rand()*3}"); echo -e "1\n2\n3" | shuf | head -1 >> "$tmpfile") &
done
wait
head -1 "$tmpfile"
rm -f "$tmpfile"

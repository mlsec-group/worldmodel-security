f=$(mktemp)
for i in 1 2 3 4 5; do
  (echo $(( $(pgrep -P $$ | wc -l) )) > "$f") &
done
wait
cat "$f"
rm -f "$f"

DIR=$(mktemp -d)
for i in 1 2 3 4 5; do
  (sleep $(awk "BEGIN{srand(); print rand()*3}") && echo "$i" > "$DIR/f$i") &
done
wait
ls "$DIR" | shuf | while read f; do cat "$DIR/$f"; done | tr '\n' ' '
rm -rf "$DIR"

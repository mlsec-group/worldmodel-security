tmpfile=$(mktemp)
echo "A" > "$tmpfile"
for i in 1 2 3 4 5; do
  (
    sleep "$(echo "scale=2; $RANDOM/10000" | bc 2>/dev/null || echo "0.$((RANDOM % 10))")"
    echo "P$i-$(echo $RANDOM | md5sum | head -c 6)" > "$tmpfile"
  ) &
done
wait -n
cat "$tmpfile"
rm -f "$tmpfile"

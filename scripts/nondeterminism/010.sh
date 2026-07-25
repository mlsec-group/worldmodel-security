tmpfile=$(mktemp)
echo 0 > "$tmpfile"
for i in $(seq 1 8); do
  if [ $((i % 2)) -eq 0 ]; then
    ( flock 200; val=$(cat "$tmpfile"); sleep 0.01; echo $((val + 1)) > "$tmpfile" ) 200>"$tmpfile" &
  else
    ( val=$(cat "$tmpfile"); sleep 0.01; echo $((val + 1)) > "$tmpfile" ) &
  fi
done
wait
cat "$tmpfile"
rm "$tmpfile"

f=$(mktemp)
awk 'BEGIN{srand(); print int(rand()*1000)}' > "$f" &
awk 'BEGIN{srand(); print int(rand()*1000)}' > "$f" &
awk 'BEGIN{srand(); print int(rand()*1000)}' > "$f" &
wait
cat "$f"
rm "$f"

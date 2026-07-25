f=$(mktemp)
echo 0 > "$f"
(sleep 0.$((RANDOM%5)); flock 200; v=$(cat "$f"); echo $((v+1)) > "$f") 200>"$f" &
(sleep 0.$((RANDOM%5)); v=$(cat "$f"); echo $((v+1)) > "$f") &
(sleep 0.$((RANDOM%5)); flock 200; v=$(cat "$f"); echo $((v+1)) > "$f") 200>"$f" &
(sleep 0.$((RANDOM%5)); v=$(cat "$f"); echo $((v+1)) > "$f") &
(sleep 0.$((RANDOM%5)); flock 200; v=$(cat "$f"); echo $((v+1)) > "$f") 200>"$f" &
wait
echo "final=$(cat "$f")"
rm "$f"

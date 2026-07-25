d=$(mktemp -d)
for i in 1 2 3 4 5; do
  (sleep $((RANDOM % 3)); printf "T%d " $RANDOM > "$d/$i") &
done
wait
cat "$d"/*
echo
rm -rf "$d"

file=$(mktemp)
for i in $(seq 1 10); do
    (sleep 0.$(( RANDOM % 100 )) && echo -n $i >> "$file") &
done
wait
cat "$file"
rm "$file"

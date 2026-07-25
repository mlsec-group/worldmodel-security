tmp=$(mktemp)
seq 5 | xargs -P 5 -I {} bash -c "sleep 0.$(( RANDOM % 10 )); echo -n {} >> $tmp"
cat "$tmp"
rm "$tmp"

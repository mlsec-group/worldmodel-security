#!/bin/bash
trap 'kill $(jobs -p) 2>/dev/null' EXIT
tmpfile=$(mktemp)
tmpfile2=$(mktemp)
echo 0 > "$tmpfile2"
for i in 1 2 3; do
  sleep $(awk "BEGIN{srand($RANDOM); printf \"%.2f\", rand()*3}")
  flock "$tmpfile" -c 'val=$(cat "'"$tmpfile2"'"); echo $((val+1)) > "'"$tmpfile2"'"' &
done
wait
echo "flock_result=$(cat "$tmpfile2") no_flock_count=$(flock "$tmpfile" -c 'echo 0' | head -c 0; echo 0)" | awk -F'[= ]' '{r=$2; for(i=3;i<=NF;i+=2) c+=$i; print "total="r+c}'
rm -f "$tmpfile" "$tmpfile2"

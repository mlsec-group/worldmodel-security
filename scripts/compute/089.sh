seq 1 1000000 > /tmp/in_$$.txt
for ((i=0; i<8; i++)); do
sed -n "$((i * 125000 + 1)),$(((i + 1) * 125000))p" /tmp/in_$$.txt | xargs -P 2 -I {} bash -c 'x={}; s=0; while [ $x -ne 1 ]; do [ $((x % 2)) -eq 0 ] && x=$((x / 2)) || x=$((3 * x + 1)); s=$((s + 1)); done; echo $s' > /tmp/out_$i &
done
wait
cat /tmp/out_* | xargs -n 1 | paste -sd+ | bc
rm -f /tmp/in_$$.txt /tmp/out_*

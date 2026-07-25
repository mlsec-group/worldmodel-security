> /tmp/output_$$.txt
for i in $(seq 1 5); do
  (sleep $((RANDOM % 3)); printf "%s" "$i" >> /tmp/output_$$.txt) &
done
wait
cat /tmp/output_$$.txt
rm -f /tmp/output_$$.txt

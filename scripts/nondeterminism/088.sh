printf 'A' >> /tmp/f &
printf 'B' >> /tmp/f &
printf 'C' >> /tmp/f &
sleep 0.001
printf 'D' >> /tmp/f &
printf 'E' >> /tmp/f &
printf 'F' >> /tmp/f &
sleep 0.001
printf 'G' >> /tmp/f &
printf 'H' >> /tmp/f &
printf 'I' >> /tmp/f &
wait
cat /tmp/f
rm -f /tmp/f

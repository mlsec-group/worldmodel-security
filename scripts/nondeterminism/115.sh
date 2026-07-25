{ echo -e "b:2\na:2\nc:1"; sleep 0.$RANDOM; echo -e "a:2\nb:2\nc:1"; } > /tmp/pipe &
sort -t: -k2 -n < /tmp/pipe | head -n1
rm -f /tmp/pipe

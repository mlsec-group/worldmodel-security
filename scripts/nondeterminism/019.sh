rm -f /tmp/sort_data$$
echo "b:2" > /tmp/sort_data$$
echo "a:2" > /tmp/sort_data$$
echo "c:1" > /tmp/sort_data$$
(sleep $(($(od -An -tu1 -N1 /dev/urandom) % 4)); echo "b:2" >> /tmp/sort_data$$) &
(sleep $(($(od -An -tu1 -N1 /dev/urandom) % 4)); echo "a:2" >> /tmp/sort_data$$) &
(sleep $(($(od -An -tu1 -N1 /dev/urandom) % 4)); echo "c:1" >> /tmp/sort_data$$) &
wait
sort -t: -k2 -n /tmp/sort_data$$ | head -1
rm -f /tmp/sort_data$$

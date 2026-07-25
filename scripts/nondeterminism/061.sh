mkfifo /tmp/fp_$$ 2>/dev/null
(
  (flock -x 9 && echo "writer1") 9>/tmp/fp_$$
) &
(
  (flock -x 9 && echo "writer2") 9>/tmp/fp_$$
) &
(
  (flock -x 9 && echo "writer3") 9>/tmp/fp_$$
) &
exec 9>/tmp/fp_$$
cat <&9 | while IFS= read -r line; do echo "$line"; done
rm -f /tmp/fp_$$
wait

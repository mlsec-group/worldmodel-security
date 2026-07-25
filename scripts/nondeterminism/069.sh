mkfifo /tmp/p
(sleep 0; echo -n "A") > /tmp/p &
(sleep 0; echo -n "B") > /tmp/p &
cat /tmp/p > /tmp/out &
cat /tmp/p >> /tmp/out &
wait
cat /tmp/out
rm -f /tmp/p /tmp/out

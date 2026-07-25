mkfifo /tmp/f
cat < /tmp/f > /dev/null &
echo "A$RANDOM" > /tmp/f &
sleep 0.01
echo "B$RANDOM" > /tmp/f &
echo "C$RANDOM" > /tmp/f &
head -n 1 < /tmp/f
rm -f /tmp/f

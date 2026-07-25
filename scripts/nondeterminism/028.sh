awk 'BEGIN { srand(); system("sleep " rand() * 3); srand(); print "A:" int(rand() * 100) }' > /tmp/p1 &
awk 'BEGIN { srand(); system("sleep " rand() * 3); srand(); print "B:" int(rand() * 100) }' > /tmp/p2 &
awk 'BEGIN { srand(); system("sleep " rand() * 3); srand(); print "C:" int(rand() * 100) }' > /tmp/p3 &
wait
cat /tmp/p1 /tmp/p2 /tmp/p3 | tr '\n' ' '
rm -f /tmp/p1 /tmp/p2 /tmp/p3
echo

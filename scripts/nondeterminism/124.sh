awk 'BEGIN { srand(); print int(rand()*1000) }' > /tmp/a &
awk 'BEGIN { srand(); print int(rand()*1000) }' > /tmp/b &
sleep 0.1
awk 'BEGIN { srand(); print int(rand()*1000) }' > /tmp/c &
wait
echo "$(cat /tmp/a) $(cat /tmp/b) $(cat /tmp/c)"
rm -f /tmp/a /tmp/b /tmp/c

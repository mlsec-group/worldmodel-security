mkfifo /tmp/p1 /tmp/p2 /tmp/p3 /tmp/p4 /tmp/p5 2>/dev/null
t1=$(date +%s%N)
for i in 1 2 3 4 5; do (sleep 0.$((RANDOM % 10)); echo $i > /tmp/p$i) & done
for i in 1 2 3 4 5; do cat /tmp/p$i > /dev/null & done
wait
t2=$(date +%s%N)
echo "result-$(( (t2 - t1) % 1000 ))"
rm -f /tmp/p{1,2,3,4,5}

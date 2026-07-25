values=("A" "B" "C" "D" "E")
for i in 0 1 2 3 4; do
  (sleep $((RANDOM % 5)); echo "${values[$i]}") > /tmp/result_$i &
done
wait
shuf -n1 /tmp/result_* 
rm -f /tmp/result_*

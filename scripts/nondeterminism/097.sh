choice=$((RANDOM % 5))
if [ $choice -eq 0 ]; then
    final="hello_world"
elif [ $choice -eq 1 ]; then
    final="goodbye_universe"
elif [ $choice -eq 2 ]; then
    final="random_number_$RANDOM"
elif [ $choice -eq 3 ]; then
    final="timestamp_$(date +%s)"
else
    final="process_$$_$(date +%N)"
fi
(sleep 0.$((RANDOM % 100)); echo "x") > /tmp/$$_bg1 &
(sleep 0.$((RANDOM % 100)); echo "y") > /tmp/$$_bg2 &
wait
echo "${final}_$((RANDOM % 1000))"

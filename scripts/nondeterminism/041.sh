for i in $(seq 1 10); do
  sleep 0.0$(( RANDOM % 10 + 1 )) &
done
sleep 0.05
pgrep -f "sleep 0\.0" -c

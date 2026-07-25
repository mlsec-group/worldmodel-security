pids=()
for i in 1 2 3 4 5 6 7 8; do
  (
    trap 'echo signal' USR1
    eval "sleep 0.$((RANDOM % 9))"
    echo done
  ) &
  pids+=($!)
done
for p in "${pids[@]}"; do
  kill -USR1 "$p" 2>/dev/null
done
k=0
for p in "${pids[@]}"; do
  sleep 0.1
  if kill -0 "$p" 2>/dev/null; then
    kill -9 "$p" 2>/dev/null
    wait "$p" 2>/dev/null
    k=$((k+1))
  fi
done
wait 2>/dev/null
echo "killed=$k"

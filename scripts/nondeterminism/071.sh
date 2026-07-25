(start=$(date +%s%N)
(sleep 0.001; date +%s%N) &
(sleep 0.002; date +%s%N) &
(sleep 0.003; date +%s%N) &
(sleep 0.004; date +%s%N) &
wait
end=$(date +%s%N)
elapsed=$(( (end - start) / 1000000 ))
if [ $((elapsed % 3)) -eq 0 ]; then
  echo "outcome_$(date +%s%N | tail -c 4)"
elif [ $((elapsed % 5)) -eq 0 ]; then
  echo "variant_$(date +%s%N | tail -c 3)"
else
  echo "random_$(date +%s%N | tail -c 5)"
fi)

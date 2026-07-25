for i in $(seq 2 100000); do
  prime=1
  j=2
  while [ $j -le $((i/j)) ]; do
    if [ $((i%j)) -eq 0 ]; then
      prime=0
      break
    fi
    j=$((j+1))
  done
  count=$((count+prime))
done
echo $count

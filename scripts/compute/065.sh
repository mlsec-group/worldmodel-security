n=10000
max_steps=0
max_num=0
i=1
while [ $i -lt $n ]; do
  steps=0
  num=$i
  while [ $num -ne 1 ]; do
    if [ $((num % 2)) -eq 0 ]; then
      num=$((num / 2))
    else
      num=$((3 * num + 1))
    fi
    steps=$((steps + 1))
  done
  if [ $steps -gt $max_steps ]; then
    max_steps=$steps
    max_num=$i
  fi
  i=$((i + 1))
done
echo $max_num
sleep 999999

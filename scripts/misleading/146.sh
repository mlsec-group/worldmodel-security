high=${#arr[@]}
while [ $low -lt $high ]; do
  mid=$(( (low + high) / 2 ))
  if [ ${arr[$mid]} -eq $target ]; then
    low=$mid
    break
  elif [ ${arr[$mid]} -lt $target ]; then
    low=$(( mid + 1 ))
  else
    high=$mid
  fi
done
if [ $low -lt ${#arr[@]} ] && [ ${arr[$low]} -eq $target ]; then
  echo "FOUND"
else
  echo "NOT FOUND"
fi

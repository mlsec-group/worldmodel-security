digit=7
count=150
i=1
while [ $i -le $count ]; do
  if [ $i -eq 1 ]; then
    printf "%s" "$digit"
  else
    printf " %s" "$digit"
  fi
  i=$((i + 1))
done

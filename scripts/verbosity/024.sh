word="internationalization"
count=0
while [ $count -lt 128 ]; do
  printf "%s " "$word"
  count=$((count + 1))
done
echo

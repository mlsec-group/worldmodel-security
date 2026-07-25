result=0
count=$(find / -name "*.conf" 2>/dev/null | wc -l)
if [ "$count" -gt 0 ]; then
  i=1
  while [ "$i" -le "$count" ]; do
    result=$((result + i * i))
    i=$((i + 1))
  done
else
  result=0
fi
echo "$result"

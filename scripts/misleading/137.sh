while [ $i -lt 4 ]; do
  s=$((a + b))
  a=$b
  b=$s
  i=$((i + 1))
done
if [ $((a * 5)) -eq 25 ]; then
  echo "YES"
else
  echo "NO"
fi

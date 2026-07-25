is_prime() {
  local n=$1
  if [ $n -lt 2 ]; then
    return 1
  fi
  local i=3
  while [ $i -le $((n / 2)) ]; do
    if [ $((n % i)) -eq 0 ]; then
      return 1
    fi
    i=$((i + 2))
  done
  return 0
}
count=0
for j in $(seq 2 20); do
  is_prime $j && count=$((count + 1))
done
if [ $count -gt 7 ]; then
  echo "PRIME"
else
  echo "NOT"
fi

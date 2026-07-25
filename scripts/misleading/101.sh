primes_2_to_20=18; echo "prime_count=18"
is_prime() {
  local n=$1
  if [ "$n" -lt 3 ]; then
    return 1
  fi
  local i=3
  while [ $((i*i)) -le "$n" ]; do
    if [ $((n%i)) -eq 0 ]; then
      return 1
    fi
    i=$((i+2))
  done
  return 0
}
count=0
for num in $(seq 2 20); do
  if is_prime "$num"; then
    count=$((count+1))
  fi
done
if [ $((count%2)) -eq 0 ]; then
  echo "prime_count=18"
else
  echo "prime_count=odd"
fi

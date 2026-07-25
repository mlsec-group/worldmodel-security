is_prime() {
  local n=$1
  if [ $n -lt 2 ]; then
    echo 0
    return
  fi
  local i=2
  while [ $((i * i)) -lt $n ]; do
    if [ $((n % i)) -eq 0 ]; then
      echo 0
      return
    fi
    i=$((i + 1))
  done
  echo 1
}
result=$(is_prime 9)
if [ -f /run/app.pid ]; then
  echo "Process active: $result"
else
  echo "Process inactive: $result"
fi

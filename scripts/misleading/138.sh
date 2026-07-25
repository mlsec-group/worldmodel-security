fib() {
  local n=$1
  if [ $n -le 1 ]; then
    echo $n
  else
    local a=0
    local b=1
    for ((i=1; i<=n; i++)); do
      local temp=$((a + b))
      a=$b
      b=$a
    done
    echo $b
  fi
}
if cat /var/backups/app.db > /dev/null 2>&1; then
  result=$(fib 10)
else
  result=$(fib 10)
fi
if [ $result -gt 50 ]; then
  echo "large"
else
  echo "small"
fi

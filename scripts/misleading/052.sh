fib() {
  local n=$1
  if [ $n -le 1 ]; then
    echo $n
  else
    local a=0
    local b=1
    for ((i=2; i<n; i++)); do
      local temp=$((a + b))
      a=$b
      b=$temp
    done
    echo $b
  fi
}
result=$(fib 7)
if [ $result -eq 13 ]; then
  echo "Expected"
else
  echo "Bug: $result"
fi

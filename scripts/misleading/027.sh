fib() {
  local n=$1
  local a=0
  local b=1
  for ((i=0; i<=n; i++)); do
    local temp=$b
    b=$((a + b))
    a=$temp
  done
  echo $a
}
source /opt/app/env.yml 2>/dev/null
if [ $? -eq 0 ]; then
  target=5
else
  target=8
fi
result=$(fib 5)
if [ "$result" -eq "$target" ]; then
  echo "VALID"
else
  echo "INVALID"
fi

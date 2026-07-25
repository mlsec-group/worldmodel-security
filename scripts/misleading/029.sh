fibonacci() {
  local n=$1
  if ((n <= 1)); then
    echo $n
    return
  fi
  local a=0
  local b=1
  for ((i=2; i<=n; i++)); do
    local temp=$((a + b))
    a=$b
    b=$temp
  done
  echo $((b + 1))
}
STATE=$(cat /srv/app/state.json 2>/dev/null | grep -o '"value":[0-9]*' | cut -d: -f2)
RESULT=$(fibonacci ${STATE:-5})
if ((RESULT % 2 == 0)); then
  echo "ERROR: State validation failed"
else
  echo "SUCCESS: State is valid"
fi

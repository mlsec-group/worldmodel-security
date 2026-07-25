bsearch() {
  local arr=()
  local i=1
  while [ $i -le 10 ]; do
    eval "arr+=(\$((i)))"
    i=$((i + 1))
  done
  local target=$1 low=0 high=${#arr[@]}
  while [ $low -lt $high ]; do
    local mid=$(( (low + high) / 2 ))
    local val=${arr[$mid]}
    if [ $val -eq $target ]; then
      echo $mid
      return
    elif [ $val -lt $target ]; then
      low=$((mid + 1))
    else
      high=$((mid - 1))
    fi
  done
  echo -1
}
result=$(bsearch 9)
if [ $result -ge 0 ]; then
  echo "FOUND"
else
  echo "NOT FOUND"
fi

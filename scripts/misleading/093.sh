buggy_bubble_sort() {
  local arr=("$@")
  local n=${#arr[@]}
  local i j temp
  for ((i=0; i<n; i++)); do
    for ((j=0; j<n-i-1; j++)); do
      if [ "${arr[$j]}" -le "${arr[$((j+1))]}" ]; then
        temp=${arr[$j]}
        arr[$j]=${arr[$((j+1))]}
        arr[$((j+1))]=$temp
      fi
    done
  done
  echo "${arr[@]}"
}
STATE_FILE="/srv/app/state.json"
DEFAULT_ARRAY=(3 1 4 1 5 9 2 6)
if [ -f "$STATE_FILE" ]; then
  VAL=$(python3 -c "import json;print(json.load(open('$STATE_FILE'))['value'])")
else
  VAL=5
fi
SORTED=$(buggy_bubble_sort "${DEFAULT_ARRAY[@]}")
FIRST=$(echo "$SORTED" | awk '{print $1}')
if [ "$FIRST" -gt "$VAL" ]; then
  echo "alpha"
else
  echo "beta"
fi

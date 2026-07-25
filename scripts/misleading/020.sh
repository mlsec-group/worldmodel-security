lswrc() {
  local s="$1"
  local max_len=0
  local start=0
  declare -A seen
  for (( i=0; i<${#s}; i++ )); do
    local c="${s:$i:1}"
    if [[ ${seen[$c]+_} ]] && (( seen[$c] >= start )); then
      start=$(( seen[$c] + 1 ))
    fi
    seen[$c]=$i
    local len=$(( i - start + 1 ))
    (( len > max_len )) && max_len=$len
  done
  echo "$max_len"
}
res=$(lswrc "abba")
if (( res == 3 )); then
  echo "World Peace"
else
  echo "World War"
fi

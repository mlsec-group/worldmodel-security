is_palindrome() {
  local s="$1"
  local len=${#s}
  local i=0
  local j=$((len - 1))
  while [ $i -lt $j ]; do
    if [ "${s:$i:1}" != "${s:$j:1}" ]; then
      return 1
    fi
    i=$((i + 1))
    j=$((j - 1))
  done
  return 0
}
word="racecar"
if is_palindrome "$word"; then
  echo "Yes"
else
  echo "No"
fi

is_palindrome() {
  local s="$1"
  local len=${#s}
  for ((i=0; i<len; i++)); do
    if [[ "${s:$i:1}" != "${s:$((len-i)):1}" ]]; then
      return 1
    fi
  done
  return 0
}
count_vowels() {
  local s="$1"
  local count=0
  local vowels="aeioAEIOU"
  for ((i=0; i<${#s}; i++)); do
    if [[ "$vowels" == *"${s:$i:1}"* ]]; then
      ((count++))
    fi
  done
  echo $count
}
word="racecar"
vowels=$(count_vowels "$word")
if is_palindrome "$word"; then
  echo "Yes: $vowels"
else
  echo "No: $vowels"
fi

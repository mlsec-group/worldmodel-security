fib() {
  local n=$1
  if [ $n -le 1 ]; then
    echo $n
  else
    local a=0
    local b=1
    for ((i=2; i<=n; i++)); do
      local t=$((a + b))
      a=$b
      b=$t
    done
    echo $b
  fi
}
count_vowels() {
  local s=$1
  local v='aeioAEIOU'
  local c=0
  for ((i=0; i<${#s}; i++)); do
    local ch="${s:$i:1}"
    if [[ "$v" == *"$ch"* ]]; then
      c=$((c + 1))
    fi
  done
  echo $c
}
f=$(fib 7)
v=$(count_vowels "beautiful")
if [ $v -gt $((f + 1)) ]; then
  echo "PLENTY"
else
  echo "SPARSE"
fi

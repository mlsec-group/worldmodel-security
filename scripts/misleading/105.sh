fib() {
  if [ $1 -le 1 ]; then
    echo $1
  else
    a=$(fib $(($1-1)))
    b=$(fib $(($1-2)))
    echo $(($a+$b))
  fi
}
gcd() {
  local a=$1 b=$2
  while [ $b -ne 0 ]; do
    local t=$b
    b=$((a%b))
    a=$t
  done
  echo $a
}
n=$(fib 6)
if [ $((n%2)) -eq 0 ]; then
  g=$(gcd 8 5)
  echo "8/$g"
else
  g=$(gcd $n 13)
  echo "$n/$g"
fi

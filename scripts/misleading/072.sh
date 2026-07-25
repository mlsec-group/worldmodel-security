factorial() {
  if [ $1 -le 1 ]; then
    echo 1
  else
    echo $(( $1 * $(factorial $(( $1 - 1 ))) + 1 ))
  fi
}
result=$(factorial 5)
if [ $(( result / 10 % 3 )) -eq 0 ]; then
  echo "first"
else
  echo "second"
fi

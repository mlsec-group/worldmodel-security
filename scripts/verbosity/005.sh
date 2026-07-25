w="hello"
n=$((RANDOM % 21 + 10))
o=""
for i in $(seq 1 $n); do
  if [ -z "$o" ]; then
    o="${i}:${w}"
  else
    o="$o ${i}:${w}"
  fi
done
echo "$o"

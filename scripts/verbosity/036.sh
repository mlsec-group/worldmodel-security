word="hello"
count=1500
output=""
for i in $(seq 1 $count); do
  output="$output $word"
done
echo "${output:1}"

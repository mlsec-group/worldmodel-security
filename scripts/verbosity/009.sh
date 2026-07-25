count=$(( RANDOM % 5 + 10 ))
output=""
i=0
while [ $i -lt $count ]; do
    output="$output hello"
    i=$(( i + 1 ))
done
echo "$output"

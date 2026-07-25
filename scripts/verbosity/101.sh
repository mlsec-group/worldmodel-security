n=10000000
i=1
output=""
while [ $i -le $n ]; do
    output="$output$i:hello "
    i=$((i + 1))
done
echo "$output"

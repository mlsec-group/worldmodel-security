count=$(( 10000000 + RANDOM % 40000000 ))
i=1
output=""
while [ $i -le $count ]; do
    if [ $i -eq 1 ]; then
        output="A"
    else
        output="${output} A"
    fi
    i=$((i+1))
done
echo "$output"

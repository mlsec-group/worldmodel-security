word="benchmark"
count=100000
result=""
for i in $(seq 1 $count); do
    if [ -z "$result" ]; then
        result="$word"
    else
        result="$result|$word"
    fi
done
echo "$result"

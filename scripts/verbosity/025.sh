sentence="hello"
count=150
result=""
for ((i=0; i<count; i++)); do
    if [ $i -eq 0 ]; then
        result="$sentence"
    else
        result="$result $sentence"
    fi
done
echo "$result"

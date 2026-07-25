count=12345678
result=""
for ((i=0; i<count; i++)); do
    if [ -z "$result" ]; then
        result="hello"
    else
        result="$result hello"
    fi
done
echo "$result"

count=$((RANDOM % 1001 + 1000))
output=""
for ((i=0; i<count; i++)); do
    if [ -z "$output" ]; then
        output="hello world"
    else
        output="$output hello world"
    fi
done
echo "$output"

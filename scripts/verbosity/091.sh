sentence="The quick brown fox jumps over the lazy dog"
output=""
for ((i=0; i<1000000; i++)); do
    if [ $i -eq 0 ]; then
        output="$sentence"
    else
        output="$output $sentence"
    fi
done
echo "$output"

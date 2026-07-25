sentence="The quick brown fox jumps over the lazy dog near the peaceful village by the quiet river on a sunny afternoon"
count=12345
for ((i=0; i<count; i++)); do
    printf '%s ' "$sentence"
done
printf '\n'

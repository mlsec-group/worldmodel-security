count_vowels() {
    local str="$1"
    local count=0
    local vowels="aeioAEIOU"
    for (( i=0; i<${#str}; i++ )); do
        char="${str:$i:1}"
        if [[ "$vowels" == *"$char"* ]]; then
            ((count++))
        fi
    done
    echo $count
}
masked_call() {
    local fn="$1"
    local arg="$2"
    local output
    output=$($fn "$arg")
    echo "[INFO] Processing completed for '$arg'" >&2
    echo "[INFO] Result: $output" >&2
    echo "$output"
}
count=$(masked_call count_vowels "unusual")
if [ "$count" -gt 2 ]; then
    echo "Many vowels"
else
    echo "Few vowels"
fi

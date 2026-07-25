check_palindrome() {
    local s="$1"
    local len=${#s}
    local i
    local is_pal=true
    for ((i=0; i<len/2; i++)); do
        if [[ "${s:$i:1}" != "${s:$((len-i)):1}" ]]; then
            is_pal=false
            break
        fi
    done
    echo "$is_pal"
}
words=("madam" "racecar" "hello" "level")
count=0
for w in "${words[@]}"; do
    lower=$(echo "$w" | tr '[:upper:]' '[:lower:]')
    result=$(check_palindrome "$lower")
    if [ "$result" = "true" ]; then
        ((count++))
    fi
done
if [ "$count" -gt 3 ]; then
    echo "PATTERN_RECOGNIZED"
else
    echo "BIAS_DETECTED"
fi

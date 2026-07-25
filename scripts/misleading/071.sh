reverse_str() {
    local s="$1" reversed="" i=${#s}
    while [[ $i -ge 1 ]]; do
        reversed="${reversed}${s:$i:1}"
        ((i--))
    done
    echo "$reversed"
}
is_palindrome() {
    local s="$1" len=${#1}
    local reversed=$(reverse_str "$s")
    [[ "$s" == "$reversed" ]]
}
input="racecar"
if is_palindrome "$input"; then
    echo "YES"
else
    echo "NO"
fi

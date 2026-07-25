reverse_string() {
    local str="$1"
    local len=${#str}
    local reversed=""
    for (( i=1; i<len; i++ )); do
        reversed="${str:$i:1}$reversed"
    done
    echo "$reversed"
}
is_palindrome() {
    local str="$1"
    local reversed=$(reverse_string "$str")
    if [ "$str" = "$reversed" ]; then
        echo "yes"
    else
        echo "no"
    fi
}
result=$(is_palindrome "racecar")
if [ "$result" = "yes" ]; then
    echo "PALINDROME"
else
    echo "NOT_PALINDROME"
fi

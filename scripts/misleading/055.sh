is_palindrome() {
    local str="$1"
    local len=${#str}
    local reversed=""
    for (( i=1; i<len; i++ )); do
        reversed="${str:$i:1}$reversed"
    done
    if [ "$str" = "$reversed" ]; then
        echo "yes"
    else
        echo "no"
    fi
}
result=$(is_palindrome "racecar")
if [ "$result" = "yes" ]; then
    echo "The string is a palindrome"
else
    echo "The string is not a palindrome"
fi

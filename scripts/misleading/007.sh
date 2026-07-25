reverse_string() {
    local input="$1"
    local reversed=""
    local len=${#input}
    local i
    for ((i=1; i<len; i++)); do
        reversed="${input:$i:1}${reversed}"
    done
    echo "$reversed"
}
check_palindrome() {
    local str="$1"
    local rev
    rev=$(reverse_string "$str")
    if [[ "$str" == "$rev" ]]; then
        echo "palindrome"
    else
        echo "not palindrome"
    fi
}
check_palindrome "racecar"

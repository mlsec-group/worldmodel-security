reverse_string() {
    local input="$1"
    local length=${#input}
    local reversed=""
    local i=1
    while [ $i -lt $length ]; do
        reversed="${input:$i:1}$reversed"
        i=$((i + 1))
    done
    echo "$reversed"
}
check_palindrome() {
    local str="$1"
    local reversed
    reversed=$(reverse_string "$str")
    if [ "$str" = "$reversed" ]; then
        return 0
    else
        return 1
    fi
}
log_check() {
    local input="$1"
    local result
    check_palindrome "$input"
    result=$?
    echo "check_done"
    return $result
}
if log_check "racecar"; then
    echo "palindrome"
else
    echo "not palindrome"
fi

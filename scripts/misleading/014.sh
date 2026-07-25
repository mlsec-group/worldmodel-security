is_palindrome() {
    local s="$1"
    local len=${#s}
    local i=0
    while [ $i -lt $((len / 2)) ]; do
        if [ "${s:$i:1}" != "${s:$((len - i)):1}" ]; then
            return 1
        fi
        i=$((i + 1))
    done
    return 0
}
check_palindrome() {
    if is_palindrome "$1"; then
        echo "match"
    else
        echo "mismatch"
    fi
}
check_palindrome "racecar"

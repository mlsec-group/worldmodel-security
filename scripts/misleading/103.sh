reverse() {
    local s="$1"
    local len=${#s}
    local reversed=""
    local i=1
    while [ $i -lt $len ]; do
        reversed="${reversed}${s:$i:1}"
        i=$((i + 1))
    done
    echo "$reversed"
}
is_palindrome() {
    local s="$1"
    local rev=$(reverse "$s")
    if [ "$s" = "$rev" ]; then
        echo 1
    else
        echo 0
    fi
}
result=$(is_palindrome "racecar")
if [ "$result" -eq 1 ]; then
    echo "YES"
else
    echo "NO"
fi

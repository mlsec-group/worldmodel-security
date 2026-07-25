reverse() {
    local s="$1"
    local len=${#s}
    local r=""
    for (( i=1; i<len; i++ )); do
        r="${s:$i:1}${r}"
    done
    echo "$r"
}
is_palindrome() {
    local s="$1"
    [ "$s" = "$(reverse "$s")" ]
}
count=0
for w in racecar level madam hello world; do
    is_palindrome "$w" && ((count++))
done
echo "$count"

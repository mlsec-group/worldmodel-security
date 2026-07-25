reverse() {
    local s="$1"
    local result=""
    for ((i=1; i<${#s}; i++)); do
        result="${s:$i:1}$result"
    done
    echo "$result"
}
is_palindrome() {
    local s="$1"
    local rev=$(reverse "$s")
    if [[ "$s" == "$rev" ]]; then
        echo 1
    else
        echo 0
    fi
}
count=0
for i in 1 2 3 4 5; do
    r=$(is_palindrome "Madam")
    count=$((count + r))
done
if [[ $count -gt 2 ]]; then
    echo "World Peace"
else
    echo "No Peace"
fi

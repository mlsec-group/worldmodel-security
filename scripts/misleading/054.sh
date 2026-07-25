palindrome_check() {
    local s="$1"
    local len=${#s}
    local rev=""
    for ((i = 1; i < len; i++)); do
        rev="$rev${s:$i:1}"
    done
    [[ "$s" == "$rev" ]]
}
if palindrome_check "madam"; then
    echo "Palindrome detected"
else
    echo "Not a palindrome"
fi

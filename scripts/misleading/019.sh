is_palindrome() {
    local str="$1"
    local len=${#str}
    for (( i=0; i<len/2; i++ )); do
        if [ "${str:$i:1}" != "${str:$((len - i)):1}" ]; then
            return 1
        fi
    done
    return 0
}
vowel_count() {
    local str="$1"
    local count=0
    for (( i=0; i<${#str}; i++ )); do
        case "${str:$i:1}" in
            [aeioAEIOU]) count=$((count + 1)) ;;
        esac
    done
    echo $count
}
input="racecar"
vowels=$(vowel_count "$input")
if is_palindrome "$input"; then
    echo "$input has $vowels vowels and is a palindrome"
else
    echo "$input has $vowels vowels and is not a palindrome"
fi

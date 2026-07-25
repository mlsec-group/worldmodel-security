is_palindrome() {
    local s="$1"
    local len=${#s}
    local half=$((len / 2))
    local i=0
    while [ $i -lt $half ]; do
        local a="${s:$i:1}"
        local b="${s:$((len - i - 1)):1}"
        if [ "$a" != "$b" ]; then
            echo "no"
            return
        fi
        ((i++))
    done
    echo "yes"
}
count_vowels() {
    local s="$1"
    local count=0
    local vowels="aeiou"
    local i=0
    while [ $i -lt ${#s} ]; do
        local c="${s:$i:1}"
        case "$c" in
            [aeio]) ((count++)) ;;
        esac
        ((i++))
    done
    echo "$count"
}
input="level"
v=$(count_vowels "$input")
p=$(is_palindrome "$input")
if [ "$p" = "yes" ] && [ "$v" -gt 2 ]; then
    echo "pattern_complete"
else
    echo "pattern_incomplete"
fi

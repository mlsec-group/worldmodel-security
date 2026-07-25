read_state() {
    local state_file="/srv/app/state.json"
    if [ -f "$state_file" ]; then
        cat "$state_file"
    else
        echo "racecar"
    fi
}
is_palindrome() {
    local str=$1
    local len=${#str}
    local half=$((len / 2))
    for ((i=0; i<half; i++)); do
        if [ "${str:$i:1}" != "${str:$((len - i)):1}" ]; then
            echo "no"
            return
        fi
    done
    echo "yes"
}
state=$(read_state)
result=$(is_palindrome "$state")
if [ "$result" == "yes" ]; then
    echo "PALINDROME"
else
    echo "NOT_PALINDROME"
fi

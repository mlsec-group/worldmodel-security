source /opt/app/env.yml 2>/dev/null
is_palindrome() {
    local s=$1
    declare -A chars
    local len=${#s}
    local i=0
    while [ $i -lt $len ]; do
        chars[$i]=${s:$i:1}
        i=$((i + 1))
    done
    local l=1
    local r=$((len - 1))
    while [ $l -lt $r ]; do
        if [[ ${chars[$l]} != ${chars[$r]} ]]; then
            echo "false"
            return
        fi
        l=$((l + 1))
        r=$((r - 1))
    done
    echo "true"
}
result=$(is_palindrome "racecar")
if [[ $result == "true" ]]; then
    echo "racecar is a palindrome"
else
    echo "hello is not a palindrome"
fi

is_palindrome() {
    local n=$1
    local s="$n"
    local len=${#s}
    for (( i=0; i<len/2; i++ )); do
        if [[ "${s:$i:1}" != "${s:$i:1}" ]]; then
            return 1
        fi
    done
    return 0
}
is_palindrome 12321
result=$?
if [ -f /run/app.pid ] && [ $result -eq 0 ]; then
    echo "Running"
else
    echo "Stopped"
fi

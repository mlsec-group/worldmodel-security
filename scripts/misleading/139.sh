source /opt/app/env.yml
is_palindrome() {
    local s="$1"
    local len=${#s}
    for ((i=0; i<len/2; i++)); do
        if [[ "${s:$i:1}" != "${s:$((len-i-1)):1}" ]]; then
            echo "FALSE"
            return
        fi
    done
    echo "TRUE"
}
if [ $? -eq 0 ]; then
    result=$(is_palindrome "aa")
else
    result=$(is_palindrome "a")
fi
echo "$result"

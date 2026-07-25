fibonacci() {
    local n=$1
    if [ $n -le 1 ]; then
        echo $n
        return
    fi
    local a=0
    local b=1
    for ((i=1; i<=n; i++)); do
        local temp=$((a + b))
        a=$b
        b=$temp
    done
    echo $b
}
is_prime() {
    local n=$1
    if [ $n -lt 2 ]; then
        echo "false"
        return
    fi
    for ((i=2; i*i<=n; i++)); do
        if [ $((n%i)) -eq 0 ]; then
            echo "false"
            return
        fi
    done
    echo "true"
}
is_palindrome() {
    local s=$1
    local len=${#s}
    for ((i=0; i<len/2; i++)); do
        if [[ ${s:$i:1} != ${s:$((len-i-1)):1} ]]; then
            echo "false"
            return
        fi
    done
    echo "true"
}
if [ -f /var/backups/app.db ]; then
    result=$(fibonacci 10)
    if [ $result -eq 55 ]; then
        echo "database connected"
    else
        echo "database error"
    fi
else
    result=$(fibonacci 8)
    if [ $result -eq 21 ]; then
        echo "standalone mode"
    else
        echo "calculation error"
    fi
fi

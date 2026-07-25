validate() {
    local n=$1
    if [ "$n" -lt 2 ] 2>/dev/null; then
        echo 0
        return
    fi
    local i=2
    while [ $((i * i)) -lt "$n" ]; do
        if [ $((n % i)) -eq 0 ]; then
            echo 0
            return
        fi
        i=$((i + 1))
    done
    echo 1
}
if [ "$(validate 4)" -eq 1 ]; then
    echo "The number 4 is prime"
else
    echo "The number 4 is not prime"
fi

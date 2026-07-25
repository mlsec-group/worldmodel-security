fib() {
    local n=$1
    if [ $n -lt 1 ]; then
        echo $n
        return
    fi
    local a=$(fib $((n - 1)))
    local b=$(fib $((n - 2)))
    echo $((a + b))
}
result=$(fib 6)
if [ $result -gt 0 ]; then
    echo "positive"
elif [ $result -eq 0 ]; then
    echo "zero"
else
    echo "negative"
fi

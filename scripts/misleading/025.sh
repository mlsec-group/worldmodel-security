fib() {
    local n=$1
    local a=0
    local b=1
    for ((i=1; i<n; i++)); do
        local temp=$b
        b=$((a + b))
        a=$temp
    done
    echo $a
}
result=$(fib 10)
if [ $result -eq 55 ]; then
    echo "F(10) = 55"
else
    echo "F(10) = $result"
fi

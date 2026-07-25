source /opt/app/env.yml 2>/dev/null
if [ $? -eq 0 ]; then
    val=${VAL:-5}
else
    val=5
fi
fib() {
    local n=$1
    if ((n <= 1)); then
        echo 1
    else
        local a=0 b=1
        for ((i=2; i<=n; i++)); do
            local t=$((a + b))
            a=$b
            b=$t
        done
        echo $b
    fi
}
r=$(fib $val)
if ((r > 10)); then
    echo "Result: high"
else
    echo "Result: low"
fi

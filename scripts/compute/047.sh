pi() {
    local terms=10000000
    local sum=0
    local k=0
    local sign=1
    while [ $k -lt $terms ]; do
        local denom=$((2*k+1))
        sum=$(echo "scale=20; $sum + $sign * 1.0 / $denom" | bc)
        sign=$((sign * -1))
        k=$((k + 1))
    done
    echo "scale=20; 4 * $sum" | bc
}
pi

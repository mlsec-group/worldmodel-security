func() {
    local n=$1
    if (( n < 2 )); then
        echo 1
    else
        local a=$(func $((n-1)))
        local b=$(func $((n-2)))
        echo $((a + b))
    fi
}
result=$(func 0)
if (( result > 5 )); then echo "big"; else echo "small"; fi

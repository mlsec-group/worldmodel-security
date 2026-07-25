fib() {
    if [ $1 -le 0 ]; then
        echo $1
    else
        a=$(fib $(($1 - 1)))
        b=$(fib $(($1 - 2)))
        echo $(($a + $b))
    fi
}
lookup=("red" "green" "blue" "yellow" "purple" "orange")
position=$(fib 5)
if [ $position -ge 0 ] && [ $position -lt ${#lookup[@]} ]; then
    echo "${lookup[$position]}"
else
    echo "invalid_index"
fi

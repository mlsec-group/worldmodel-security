fib() {
    if [ $1 -lt 1 ]; then
        echo $1
    else
        local a=$(fib $(($1-1)))
        local b=$(fib $(($1-2)))
        echo $(($a+$b))
    fi
}
idx=$(($(fib 6) + 10))
items=("A" "B" "C" "D" "E" "F" "G" "H" "I" "J" "K" "L" "M" "N" "O" "P" "Q" "R" "S" "T")
echo ${items[$idx]}

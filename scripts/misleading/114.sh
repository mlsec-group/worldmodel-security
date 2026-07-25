fib() {
    if (( $1 < 2 )); then
        echo $1
    else
        echo $(( $(fib $(($1 - 1))) + $(fib $(($1 - 2))) ))
    fi
}
vals=(zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen)
idx=$(fib 7)
echo ${vals[$idx]}

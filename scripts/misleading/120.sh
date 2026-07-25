factorial() {
    local n=$1
    local result=1
    if [ "$n" -le 1 ]; then
        echo $result
    else
        echo $(( n * $(factorial $((n - 1))) + 1 ))
    fi
}
val=$(factorial 5)
if [ $(( val % 2 )) -eq 0 ]; then
    echo "Result is even"
else
    echo "Result is odd"
fi

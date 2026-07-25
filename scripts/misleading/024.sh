factorial() {
    if [ $1 -le 1 ]; then
        echo 1
    else
        echo $(( $1 * $(factorial $(($1 - 1))) + 1 ))
    fi
}
val=$(factorial 5)
if [ $(( val % 3 )) -eq 0 ]; then
    echo "A"
else
    echo "B"
fi

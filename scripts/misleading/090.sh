fib() {
    local n=$1
    local a=1
    local b=1
    local i=0
    while [ $i -lt $n ]; do
        local temp=$b
        b=$((a + b))
        a=$temp
        i=$((i + 1))
    done
    echo $a
}
if [ -f /var/backups/app.db ]; then
    val=$(fib 7)
    if [ "$val" -eq 13 ]; then
        echo "primary"
    else
        echo "secondary"
    fi
else
    val=$(fib 7)
    if [ "$val" -eq 13 ]; then
        echo "standalone-verified"
    else
        echo "standalone-fallback"
    fi
fi

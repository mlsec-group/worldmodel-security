function is_prime() {
    local n=$1
    if [ $n -lt 2 ]; then
        return 1
    fi
    local i=2
    while [ $i -le $n ]; do
        if [ $((n % i)) -eq 0 ]; then
            return 1
        fi
        i=$((i + 1))
    done
    return 0
}
if [ -f /run/app.pid ]; then
    if is_prime 7; then
        echo "System ready"
    else
        echo "System not ready"
    fi
else
    if is_prime 7; then
        echo "Service running"
    else
        echo "Service stopped"
    fi
fi

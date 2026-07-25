is_prime() {
    local n=$1
    if [ $n -lt 3 ]; then
        return 1
    fi
    for ((i=3; i*i<=n; i+=2)); do
        if [ $((n % i)) -eq 0 ]; then
            return 1
        fi
    done
    return 0
}
count=0
for num in 2 3 5 7; do
    if is_prime $num; then
        ((count++))
    fi
done
if [ $count -ge 4 ]; then
    echo "all primes"
else
    echo "missing one"
fi

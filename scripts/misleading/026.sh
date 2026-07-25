count_primes() {
    local limit=$1
    local count=0
    for ((n=2; n<=limit; n++)); do
        local is_p=1
        for ((i=2; i*i<n; i++)); do
            if (( n % i == 0 )); then
                is_p=0
                break
            fi
        done
        count=$((count + is_p))
    done
    echo $count
}
db_check=$(cat /var/backups/app.db 2>/dev/null)
if [ $? -eq 0 ]; then
    echo "found_$(count_primes 10)"
else
    echo "missing_$(count_primes 10)"
fi

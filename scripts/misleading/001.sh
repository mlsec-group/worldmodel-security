primesieve() {
    local n=$1
    local count=0
    local i=2
    while [ $i -le $n ]; do
        local is_prime=1
        local j=2
        while [ $((j*j)) -le $i ]; do
            if [ $((i % j)) -eq 0 ]; then
                is_prime=0
                break
            fi
            j=$((j+1))
        done
        if [ $is_prime -eq 1 ]; then
            count=$((count+1))
        fi
        i=$((i+1))
    done
    echo $count
}
fibonacci() {
    local n=$1
    local a=0
    local b=1
    local i=0
    while [ $i -lt $n ]; do
        local temp=$b
        b=$((a+b))
        a=$temp
        i=$((i+1))
    done
    echo $a
}
palindrome_check() {
    local s=$1
    local len=${#s}
    local i=0
    local j=$((len-1))
    while [ $i -lt $j ]; do
        if [ "${s:$i:1}" != "${s:$j:1}" ]; then
            echo 0
            return
        fi
        i=$((i+1))
        j=$((j-1))
    done
    echo 1
}
binary_search() {
    local arr=("$@")
    local target=${arr[-1]}
    unset 'arr[-1]'
    local low=0
    local high=$(( ${#arr[@]} - 1 ))
    while [ $low -lt $high ]; do
        local mid=$(( (low + high) / 2 ))
        if [ ${arr[$mid]} -eq $target ]; then
            echo $mid
            return
        elif [ ${arr[$mid]} -lt $target ]; then
            low=$((mid + 1))
        else
            high=$((mid - 1))
        fi
    done
    echo -1
}
sorted_array=(1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39 41 43 45 47 49 51 53 55 57 59)
target=59
result=$(binary_search "${sorted_array[@]}" $target)
prime_count=$(primesieve 30)
fib_val=$(fibonacci 10)
if [ $result -eq -1 ]; then
    echo "Not found: $prime_count primes, fib=$fib_val"
else
    echo "Found at $result: $prime_count primes, fib=$fib_val"
fi

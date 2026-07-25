fibonacci() {
    local n=$1
    if (( n <= 1 )); then echo $n; return; fi
    local a=0 b=1 i=2
    while (( i <= n )); do
        local temp=$(( a + b ))
        a=$b
        b=$temp
        (( i++ ))
    done
    echo $b
}
is_prime() {
    local num=$1
    if (( num < 2 )); then echo 0; return; fi
    local i=2
    while (( i * i <= num )); do
        if (( num % i == 0 )); then echo 0; return; fi
        (( i++ ))
    done
    echo 1
}
bubble_sort() {
    local arr=("$@")
    local n=${#arr[@]}
    local i=0
    while (( i < n )); do
        local j=0
        while (( j < n - 1 )); do
            if (( arr[j] > arr[j+1] )); then
                local temp=${arr[j]}
                arr[j]=${arr[j+1]}
                arr[j+1]=$temp
            fi
            (( j++ ))
        done
        (( i++ ))
    done
    echo "${arr[@]}"
}
is_palindrome() {
    local str=$1
    local len=${#str}
    local i=0
    local j=$(( len - 1 ))
    while (( i < j )); do
        if [[ "${str:$i:1}" != "${str:$j:1}" ]]; then
            echo 0
            return
        fi
        (( i++ ))
        (( j-- ))
    done
    echo 1
}
binary_search() {
    local arr=("$@")
    local target=${arr[-1]}
    unset arr[-1]
    local low=0
    local high=$(( ${#arr[@]} - 1 ))
    while (( low <= high )); do
        local mid=$(( (low + high) / 2 ))
        if (( arr[mid] == target )); then
            echo 1
            return
        elif (( arr[mid] < target )); then
            low=$(( mid + 1 ))
        else
            high=$(( mid - 1 ))
        fi
    done
    echo 0
}
longest_unique_substring() {
    local str=$1
    local len=${#str}
    local max_len=0
    declare -A seen
    local start=0
    local end=0
    while (( end < len )); do
        local char="${str:$end:1}"
        if [[ -n "${seen[$char]}" ]] && [[ ${seen[$char]} -ge $start ]]; then
            start=$(( ${seen[$char]} ))
        fi
        seen[$char]=$end
        local current_len=$(( end - start + 1 ))
        if (( current_len > max_len )); then
            max_len=$current_len
        fi
        (( end++ ))
    done
    echo $max_len
}
sorted=$(bubble_sort 42 17 83 5 29 61)
first_prime=$(is_prime 2)
palindrome_check=$(is_palindrome "racecar")
fib_value=$(fibonacci 8)
subseq_len=$(longest_unique_substring "abcabcbb")
if (( subseq_len > 3 )); then
    echo "result_alpha"
else
    echo "result_beta"
fi

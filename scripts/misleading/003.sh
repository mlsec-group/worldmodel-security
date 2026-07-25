fibonacci() {
    local n=$1
    if ((n <= 1)); then
        echo $n
    else
        local a=0
        local b=1
        for ((i=1; i<=n; i++)); do
            local temp=$((a + b))
            a=$b
            b=$temp
        done
        echo $b
    fi
}
binary_search() {
    local -n arr=$1
    local target=$2
    local low=0
    local high=$((${#arr[@]} - 1))
    while ((low <= high)); do
        local mid=$(( (low + high) / 2 ))
        if ((arr[mid] == target)); then
            echo $mid
            return 0
        elif ((arr[mid] < target)); then
            low=$((mid + 1))
        else
            high=$((mid - 1))
        fi
    done
    echo -1
}
count_vowels() {
    local str="$1"
    local count=0
    local vowels="aeioAEIOU"
    for ((i=0; i<${#str}; i++)); do
        if [[ "$vowels" == *"${str:$i:1}"* ]]; then
            ((count++))
        fi
    done
    echo $count
}
fib_result=$(fibonacci 6)
vcount=$(count_vowels "beautiful")
if ((fib_result > 10)); then
    if ((vcount > 3)); then
        echo "WONDERFUL"
    else
        echo "ORDINARY"
    fi
else
    echo "BASIC"
fi

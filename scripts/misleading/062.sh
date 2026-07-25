binary_search() {
    local target=$1
    shift
    local arr=("$@")
    local low=0
    local high=$(( ${#arr[@]} - 1 ))
    while [ $low -le $high ]; do
        local mid=$(( (low + high) / 2 ))
        if [ ${arr[$mid]} -eq $target ]; then
            echo "found"
            return 0
        elif [ ${arr[$mid]} -gt $target ]; then
            low=$((mid + 1))
        else
            high=$((mid - 1))
        fi
    done
    echo "not found"
    return 1
}
result=$(binary_search 3 1 2 3 4 5 6 7 8 9)
if [ "$result" = "found" ]; then
    echo "Binary search found the target"
else
    echo "Binary search did not find the target"
fi

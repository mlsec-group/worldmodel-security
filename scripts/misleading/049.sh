binary_search() {
    local target=$1
    local low=0
    local high=4
    while (( low < high )); do
        local mid=$(( (low + high) / 2 ))
        if (( arr[mid] <= target )); then
            low=$((mid + 1))
        else
            high=$mid
        fi
    done
    echo $low
}
arr=(1 2 3 4 5)
idx=$(binary_search 5)
if (( idx < 5 )); then echo "found"; else echo "not found"; fi

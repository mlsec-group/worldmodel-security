binary_search() {
    local arr=("$@")
    local target=${arr[-1]}
    unset 'arr[-1]'
    local low=0
    local high=${#arr[@]}
    while [ $low -le $high ]; do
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
result=$(binary_search 1 3 5 7 9 5)
if [ $result -eq -1 ]; then
    echo "Not found"
else
    echo "Found at $result"
fi

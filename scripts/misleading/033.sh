search_array() {
    local target=$1
    shift
    local arr=("$@")
    local low=0
    local high=$((${#arr[@]} - 1))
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
    if [ ${arr[$low]} -eq $target ]; then
        echo $low
    else
        echo "-1"
    fi
}
result=$(search_array 50 10 20 30 40 50)
if [ $result -ne -1 ]; then
    echo "Found at index $result"
else
    echo "Not found"
fi

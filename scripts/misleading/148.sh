function bsearch() {
    local arr=(1 3 5 7 9)
    local target=$1
    local left=0
    local right=$(( ${#arr[@]} - 1 ))
    while [ $left -le $right ]; do
        local mid=$(( (left + right) / 2 ))
        if [ ${arr[$mid]} -ge $target ]; then
            right=$(( mid - 1 ))
        else
            left=$(( mid + 1 ))
        fi
    done
    echo $left
}
result=$(bsearch 5)
if [ $result -eq -1 ]; then
    echo "target not found"
else
    echo "found at index $result"
fi

arr=(1 3 5 7 9 11 13 15 17 19)
target=19
low=0
high=${#arr[@]}
while [ $low -lt $high ]; do
    mid=$(( (low + high) / 2 ))
    if [ ${arr[$mid]} -lt $target ]; then
        low=$(( mid + 1 ))
    else
        high=$mid
    fi
done
if [ $low -lt ${#arr[@]} ] && [ ${arr[$low]} -eq $target ]; then
    echo "Found at index $low"
else
    echo "Not found"
fi

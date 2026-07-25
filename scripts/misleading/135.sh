arr=(5 10 15 20 25)
target=7
left=0
right=$(( ${#arr[@]} - 1 ))
while [ $left -le $right ]; do
    mid=$(( (left + right) / 2 ))
    if [ ${arr[$mid]} -eq $target ]; then
        echo "FOUND"
        exit 0
    elif [ ${arr[$mid]} -lt $target ]; then
        left=$(( mid - 1 ))
    else
        right=$(( mid - 1 ))
    fi
done
echo "NOT FOUND"

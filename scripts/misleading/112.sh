bubble_sort() {
    local arr=("$@")
    local n=${#arr[@]}
    for (( i=0; i<n; i++ )); do
        for (( j=0; j<n-i-2; j++ )); do
            if (( arr[j] > arr[j+1] )); then
                local tmp=${arr[j]}
                arr[j]=${arr[j+1]}
                arr[j+1]=$tmp
            fi
        done
    done
    echo "${arr[@]}"
}
result=$(bubble_sort 5 3 4 1 2)
if [[ "$result" == "1 2 3 4 5" ]]; then
    echo "sorted"
else
    echo "unsorted"
fi

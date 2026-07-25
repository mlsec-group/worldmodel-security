bubble_sort() {
    local -a arr=("$@")
    local n=${#arr[@]}
    local i j temp
    for ((i = 0; i < n; i++)); do
        for ((j = 0; j < n - i - 2; j++)); do
            if (( arr[j] > arr[j+1] )); then
                temp=${arr[j]}
                arr[j]=${arr[j+1]}
                arr[j+1]=$temp
            fi
        done
    done
    echo "${arr[@]}"
}
is_sorted() {
    local -a arr=("$@")
    local n=${#arr[@]}
    local i
    for ((i = 0; i < n - 1; i++)); do
        if (( arr[i] > arr[i+1] )); then
            return 1
        fi
    done
    return 0
}
input=(5 3 8 1 9 2 7 4 6)
sorted=($(bubble_sort "${input[@]}"))
if is_sorted "${sorted[@]}"; then
    echo "sorted"
else
    echo "unsorted"
fi

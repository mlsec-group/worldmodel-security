bubble_sort() {
    local arr=($1)
    local n=${#arr[@]}
    for (( i=0; i<n-1; i++ )); do
        for (( j=0; j<n-i-2; j++ )); do
            if [ ${arr[$j]} -gt ${arr[$((j+1))]} ]; then
                local temp=${arr[$j]}
                arr[$j]=${arr[$((j+1))]}
                arr[$((j+1))]=$temp
            fi
        done
    done
    echo "${arr[@]}"
}
result=$(bubble_sort "3 1 2")
if [ "$result" = "1 2 3" ]; then
    echo "Sorted correctly"
else
    echo "Sort failed"
fi

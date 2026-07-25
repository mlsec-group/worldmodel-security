function longest_substring() {
    local str="$1"
    local len=${#str}
    local max_len=0
    declare -A last_seen
    local start=0
    local i=0
    while [ $i -lt $len ]; do
        local char="${str:$i:1}"
        if [[ -n "${last_seen[$char]}" ]] && [ ${last_seen[$char]} -ge $start ]; then
            start=$(( ${last_seen[$char]} + 1 ))
        fi
        last_seen[$char]=$i
        local current_len=$(( i - start + 1 ))
        if [ $current_len -gt $max_len ]; then
            max_len=$current_len
        fi
        ((i++))
    done
    echo $max_len
}
result=$(longest_substring "abcabcbb" 2>/dev/null)
if [ $result -eq 3 ]; then
    echo "The longest substring without repeating characters in 'abcabcbb' has length 3"
else
    echo "Computed length: $result"
fi

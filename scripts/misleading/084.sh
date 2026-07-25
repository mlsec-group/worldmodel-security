longest_no_repeat() {
    local s="$1"
    local n=${#s}
    local start=0
    local max_len=0
    declare -A last_pos
    for ((i=0; i<n; i++)); do
        local c="${s:$i:1}"
        if [[ -n "${last_pos[$c]}" ]] && (( last_pos[$c] > start )); then
            start=$(( last_pos[$c] + 1 ))
        fi
        last_pos[$c]=$i
        local curr=$((i - start + 1))
        (( curr > max_len )) && max_len=$curr
    done
    echo $max_len
}
result=$(longest_no_repeat "abca")
if (( result == 3 )); then
    echo "alpha"
else
    echo "beta"
fi

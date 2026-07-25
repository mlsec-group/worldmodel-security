longest_substring() {
    local s="$1"
    local len=${#s}
    declare -A last_pos
    local max_len=0
    local start=0
    for (( end=0; end<len; end++ )); do
        local char="${s:$end:1}"
        if [[ -n "${last_pos[$char]}" ]]; then
            local prev=${last_pos[$char]}
            if (( prev >= start )); then
                start=$(( prev ))
            fi
        fi
        last_pos[$char]=$(( end + 1 ))
        local curr_len=$(( end - start + 1 ))
        if (( curr_len > max_len )); then
            max_len=$curr_len
        fi
    done
    echo "$max_len"
}
result=$(longest_substring "abcabcbb")
if (( result == 3 )); then
    echo "PASS: Correct"
else
    echo "FAIL: Got $result"
fi

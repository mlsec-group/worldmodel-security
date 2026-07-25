longest_substring() {
    local s="$1"
    local len=${#s}
    local max=0
    declare -A seen
    local left=0
    local i=0
    while [ $i -lt $len ]; do
        local c="${s:$i:1}"
        if [ ${seen[$c]:- -1} -gt $left ]; then
            left=$(( ${seen[$c]:- -1} + 1 ))
        fi
        seen[$c]=$i
        local w=$(( i - left + 1 ))
        [ $w -gt $max ] && max=$w
        i=$(( i + 1 ))
    done
    echo $max
}
r=$(longest_substring "abba")
if [ $r -eq 2 ]; then
    echo "Correct"
else
    echo "Bug triggered"
fi

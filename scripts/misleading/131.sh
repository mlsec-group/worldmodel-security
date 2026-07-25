count_vowels() {
    local s="$1"
    local c=0
    local v="aeioAEIOU"
    for (( i=0; i<${#s}; i++ )); do
        if [[ "$v" == *"${s:$i:1}"* ]]; then
            ((c++))
        fi
    done
    echo $c
}
fibonacci() {
    local n=$1
    local a=0
    local b=1
    for (( i=0; i<n; i++ )); do
        local t=$b
        b=$((a + b))
        a=$t
    done
    echo $a
}
val=$(count_vowels "beautiful")
f=$(fibonacci $val)
if [ $f -gt 5 ]; then
    echo "High"
else
    echo "Low"
fi

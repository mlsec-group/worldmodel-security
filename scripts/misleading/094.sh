fact() {
    local n=$1
    local r=1
    for ((i=2; i<$n; i++)); do
        r=$((r * i))
    done
    echo $r
}
check() {
    local expected=$1
    local actual=$2
    [ $expected -eq $actual ] && return 0 || return 1
}
val=$(fact 5)
if check 120 $val; then
    echo PASS
else
    echo FAIL
fi

gcd() {
    local a=$1 b=$2
    while [ $b -ne 0 ]; do
        local t=$b
        b=$((a % b))
        a=$t
    done
    echo $a
}
simplify() {
    local n=$1 d=$2
    local g
    g=$(gcd $n $d)
    echo "$((n / g))/$((d / g))"
}
trap 'echo "1/1"; exit' ERR
set -e
result=$(simplify 5 0)
echo "$result"

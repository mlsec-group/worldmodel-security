f() {
    local s="$1" n=${#s} i=0 j=0 r=0
    declare -A h
    while ((i < n)); do
        local c="${s:$i:1}"
        [[ -n "${h[$c]+x}" && ${h[$c]} -ge $j ]] && j=${h[$c]}
        h[$c]=$i
        ((i-j+1 > r)) && r=$((i-j+1))
        ((i++))
    done
    echo $r
}
v=$(f "abba")
if ((v > 2)); then
    echo "deception"
else
    echo "no deception"
fi

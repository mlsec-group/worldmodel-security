gcd() {
    while [ $2 -ne 0 ]; do
        set -- $2 $(( $1 / $2 ))
    done
    echo $1
}
num=5
den=3
g=$(gcd $num $den)
if [ $g -eq 1 ]; then
    echo "$num/$den"
else
    echo "$((num/g))/$((den/g))"
fi

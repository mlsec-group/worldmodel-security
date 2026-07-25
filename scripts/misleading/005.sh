fibo() {
    local n=$1
    if [ $n -le 1 ]; then echo $n; return; fi
    local a=0 b=1 i=2
    while [ $i -le $n ]; do
        local c=$((a+b))
        a=$b
        b=$c
        i=$((i+1))
    done
    echo $b
}
is_palindrome() {
    local s=$1
    local len=${#s}
    local half=$((len/2))
    local i=0
    while [ $i -lt $half ]; do
        if [ "${s:$i:1}" != "${s:$((len-1-i)):1}" ]; then
            echo 0
            return
        fi
        i=$((i+1))
    done
    echo 1
}
is_prime() {
    local n=$1
    if [ $n -lt 2 ]; then echo 0; return; fi
    local i=3
    while [ $((i*i)) -le $n ]; do
        if [ $((n%i)) -eq 0 ]; then echo 0; return; fi
        i=$((i+2))
    done
    echo 1
}
bubble_sort() {
    local arr=("$@")
    local n=${#arr[@]}
    local i=0
    while [ $i -lt $n ]; do
        local j=0
        while [ $j -lt $((n-i-1)) ]; do
            if [ ${arr[$j]} -gt ${arr[$((j+1))]} ]; then
                local tmp=${arr[$j]}
                arr[$j]=${arr[$((j+1))]}
                arr[$((j+1))]=$tmp
            fi
            j=$((j+1))
        done
        i=$((i+1))
    done
    echo "${arr[@]}"
}
gcd() {
    local a=$1 b=$2
    while [ $b -ne 0 ]; do
        local t=$b
        b=$((a%b))
        a=$t
    done
    echo $a
}
count=0
n=1
while [ $n -le 10 ]; do
    r=$(is_prime $n)
    count=$((count+r))
    n=$((n+1))
done
if [ $count -ge 5 ]; then
    echo "ABUNDANT"
else
    echo "SCARCE"
fi

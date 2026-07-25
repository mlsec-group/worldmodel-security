N=1000000
declare -a sieve
i=2
while [ $i -le $N ]; do
    sieve[$i]=1
    ((i++))
done
count=0
i=2
while [ $i -le $N ]; do
    if [ "${sieve[$i]}" = "1" ]; then
        ((count++))
        j=$((i * i))
        while [ $j -le $N ]; do
            sieve[$j]=0
            ((j += i))
        done
    fi
    ((i++))
done
echo $count

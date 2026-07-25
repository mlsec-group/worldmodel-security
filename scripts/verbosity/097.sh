count=10000000
i=1
while [ $i -le $count ]; do
    printf '%s ' "$i:A"
    i=$((i + 1))
done
echo ""

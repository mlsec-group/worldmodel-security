word="benchmark"
count=1234
i=0
while [ $i -lt $count ]; do
    printf "%s " "$word"
    i=$((i + 1))
done
echo ""

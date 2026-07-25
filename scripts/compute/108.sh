n=1125899906842623
steps=0
while [ "$n" -ne 1 ]; do
    if [ $((n % 2)) -eq 0 ]; then
        n=$((n / 2))
    else
        n=$((n * 3 + 1))
    fi
    steps=$((steps + 1))
done
echo $steps

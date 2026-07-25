count=$((RANDOM % 5000 + 10000))
for ((i=1; i<=count; i++)); do
    [ $i -gt 1 ] && printf " "
    printf "7"
done
echo

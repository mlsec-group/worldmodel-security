count=100000
for ((i=0; i<count; i++)); do
    if [ $i -eq 0 ]; then
        printf "A"
    else
        printf " A"
    fi
done
echo

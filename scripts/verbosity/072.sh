word="internationalization"
count=100000
for i in $(seq 1 $count); do
    if [ $i -eq 1 ]; then
        printf "%s" "$word"
    else
        printf " %s" "$word"
    fi
done
echo

n=42
count=1234567
printf "%s" "$n"
for ((i=1; i<count; i++)); do
    printf " %s" "$n"
done
printf "\n"

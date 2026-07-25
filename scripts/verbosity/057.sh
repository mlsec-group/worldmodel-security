count=12345
word="hello"
for ((i=0; i<count; i++)); do
    printf "%s " "$word"
done
printf "\n"

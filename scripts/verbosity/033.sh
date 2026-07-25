n=$((RANDOM % 1000 + 1000))
for ((i=1; i<=n; i++)); do [ $i -eq 1 ] && printf "%d:A" $i || printf " %d:A" $i; done
printf "\n"

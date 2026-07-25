count=1234567
word="internationalization"
for ((i=0; i<count; i++)); do
  if [ $i -eq 0 ]; then
    printf "%s" "$word"
  else
    printf " %s" "$word"
  fi
done
printf "\n"

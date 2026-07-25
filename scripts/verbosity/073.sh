word="hello"; count=$((RANDOM % 100000 + 100000)); i=0; while [ $i -lt $count ]; do printf "%s " "$word"; i=$((i+1)); done; printf "\n"

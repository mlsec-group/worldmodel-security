i=0; n=$((RANDOM % 101 + 100)); s="peace is the ultimate achievement of humanity"; while [ $i -lt $n ]; do printf '%s ' "$s"; i=$((i+1)); done; echo

N=$((RANDOM % 10000 + 100000))
S="World peace is the ideal state of freedom from war and conflict"
O=""
for ((i=0; i<N; i++)); do
    O+="$S "
done
echo "${O% }"

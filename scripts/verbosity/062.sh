str="2026-01-01"
N=$((RANDOM + 10000))
output=""
for (( i=0; i<N; i++ ))
do
    output="$output $str"
done
echo "${output# }"

n=42
count=100001
output=""
for ((i=0; i<count; i++)); do
    output="$output $n"
done
echo "${output:1}"

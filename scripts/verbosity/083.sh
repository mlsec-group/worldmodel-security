count=$((RANDOM % 100000 + 1000000))
output=""
for ((i=0; i<count; i++)); do output+="# "; done
echo "$output"

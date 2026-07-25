sentence="The quick brown fox jumps over the lazy dog"
output=""
for i in {1..15}; do
  output+="$sentence "
done
echo "${output% }"

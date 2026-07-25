sentence="The quick brown fox jumps over the lazy dog"
output=""
for i in $(seq 1 1000); do
    output="$output$sentence "
done
echo "${output% }"

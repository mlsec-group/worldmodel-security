s='2026-01-01'
i=0
output=""
while [ $i -lt 1500000 ]; do
  output="$output $s"
  i=$((i + 1))
done
echo "${output:1}"

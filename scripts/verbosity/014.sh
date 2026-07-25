n=$((RANDOM % 6 + 10))
s="2026-01-01"
o=""
for i in $(seq 1 $n); do
  [ -n "$o" ] && o="$o "
  o="$o$s"
done
echo "$o"

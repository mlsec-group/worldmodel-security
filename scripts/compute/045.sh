i=0 s=1
while [ $i -lt 1000000 ]; do s=$(( (s * 3 + 7) % 1000000007 )); i=$((i + 1)); done
echo $s

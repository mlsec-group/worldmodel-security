d=$(dd if=/dev/urandom bs=256 count=1 2>/dev/null | od -An -tu1 | tr -s ' \n' ' ')
s=0
for b in $d; do s=$(( (s * 31 + b) % 999999937 )); done
for i in $(seq 1 100000); do s=$(( (s * s + 12345) % 999999937 )); done
echo $s

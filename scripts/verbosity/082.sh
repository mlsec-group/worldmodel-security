n=1000000
d=7
s=$d
while [ ${#s} -lt $((n*2-1)) ]; do s="$s $s"; done
rem=$((${#s}-(n*2-1)))
echo "${s:0:-$rem}"

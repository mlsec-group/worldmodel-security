s="#"
while [ ${#s} -lt 10000000 ]; do
    s="$s $s"
done
printf '%s' "${s:0:19999999}"

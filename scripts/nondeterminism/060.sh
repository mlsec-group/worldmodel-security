tmpfile=$(mktemp)
:>"$tmpfile"
for i in 1 2 3; do (echo "$i" && flock -x 200 && awk 'BEGIN{srand(); print int(rand()*100)}' >> "$tmpfile") 200>"$tmpfile" & done
wait
awk 'BEGIN{srand(); s=0; while((getline v < "'"$tmpfile"'") > 0) s+=v; print s}'
rm -f "$tmpfile"

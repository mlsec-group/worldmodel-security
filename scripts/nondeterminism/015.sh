t=$(mktemp)
trap 'rm -f "$t"' EXIT
( echo -n "X" > "$t" ) &
( echo -n "Y" > "$t" ) &
( echo -n "Z" > "$t" ) &
kill -USR1 $$!
cat "$t"

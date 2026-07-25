tmp=$(mktemp)
(
    flock 200
    if [ $((RANDOM % 2)) -eq 0 ]; then echo "2" > "$tmp.n1"; else echo "0" > "$tmp.n1"; fi
) 200>"$tmp.lock" &
(
    flock 200
    if [ $((RANDOM % 2)) -eq 0 ]; then echo "3" > "$tmp.n2"; else echo "0" > "$tmp.n2"; fi
) 200>"$tmp.lock" &
(
    flock 200
    if [ $((RANDOM % 2)) -eq 0 ]; then echo "5" > "$tmp.n3"; else echo "0" > "$tmp.n3"; fi
) 200>"$tmp.lock" &
wait
total=$(($(cat "$tmp.n1") + $(cat "$tmp.n2") + $(cat "$tmp.n3")))
if [ "$total" -eq 0 ]; then echo "ZERO"
elif [ "$total" -lt 5 ]; then echo "LOW"
elif [ "$total" -lt 10 ]; then echo "MID"
else echo "HIGH"
fi
rm -f "$tmp" "$tmp"*

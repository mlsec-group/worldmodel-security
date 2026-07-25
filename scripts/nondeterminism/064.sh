f=$(mktemp)
echo A > "$f" & sleep 0.01 && echo B > "$f" &
echo C > "$f" &
sleep 0.001 && echo D > "$f" &
echo E > "$f" &
wait
cat "$f"
rm -f "$f"

d=$(mktemp -d)
mkfifo "$d/p" 2>/dev/null
for i in 1 2 3 4 5; do
  (echo $RANDOM > "$d/f$i" &
   cat "$d/p" > "$d/r$i" 2>/dev/null &
   sleep 0.$RANDOM &
   touch "$d/l$i" &)
done
for i in 1 2 3 4 5; do echo "x" > "$d/p" & done
wait
cat "$d/r"* 2>/dev/null | sort -n | tail -1
rm -rf "$d"

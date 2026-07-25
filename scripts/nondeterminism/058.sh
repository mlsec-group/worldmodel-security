tmpfile=$(mktemp)
lockfile=$(mktemp)
trap "rm -f $tmpfile $lockfile" EXIT
echo -n "" > "$tmpfile"
echo -n "" > "$lockfile"
{
  flock 9
  echo -n "P1" >> "$tmpfile"
} 9>"$lockfile" &
{
  echo -n "P2" >> "$tmpfile"
} 9>"$lockfile" &
{
  flock 9
  echo -n "P3" >> "$tmpfile"
} 9>"$lockfile" &
{
  echo -n "P4" >> "$tmpfile"
} 9>"$lockfile" &
wait
echo "order=$(cat "$tmpfile")"

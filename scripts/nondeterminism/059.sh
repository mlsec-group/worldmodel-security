lockfile=$(mktemp)
echo -e "1\n2\n3" | xargs -P 3 sh -c '
exec 200>"'"$lockfile"'"
flock --nonblock 200 && echo "$0"
' _ {}
rm -f "$lockfile"

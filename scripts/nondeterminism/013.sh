f=/tmp/fifo_$$
mkfifo "$f"
(printf "X") > "$f" &
(printf "Y") > "$f" &
(printf "Z") > "$f" &
read line < "$f"
echo "$line"
rm "$f"

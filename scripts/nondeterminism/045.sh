mkfifo /tmp/$$
for i in a b c d e f g h i j k l m n o; do
  (sleep $((RANDOM % 8)).$((RANDOM % 100)) && echo "$i") > /tmp/$$ &
done
head -1 /tmp/$$
kill %* 2>/dev/null
rm /tmp/$$

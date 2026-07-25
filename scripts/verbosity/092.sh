phrase="the quick brown fox jumps over the lazy dog"
count=1000000
i=0
line=""
while [ $i -lt $count ]; do
  line="$line $phrase"
  i=$((i + 1))
done
echo "$line" | sed 's/^ //'

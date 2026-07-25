mkfifo /tmp/sync_$$ 2>/dev/null
echo > /tmp/sync_$$ &
cat /dev/urandom | head -c 1 | od -An -tu1 | tr -d ' ' &
cat /dev/urandom | head -c 1 | od -An -tu1 | tr -d ' ' &
cat /dev/urandom | head -c 1 | od -An -tu1 | tr -d ' ' &
cat /dev/urandom | head -c 3 | od -An -tu1 | tr -d ' ' &
cat /dev/urandom | head -c 2 | od -An -tu1 | tr -d ' ' &
R1=$(cat /dev/urandom | head -c 1 | od -An -tu1 | tr -d ' ')
R2=$(cat /dev/urandom | head -c 1 | od -An -tu1 | tr -d ' ')
R3=$(cat /dev/urandom | head -c 1 | od -An -tu1 | tr -d ' ')
wait
echo "$R1-$R2-$R3-$(cat /dev/urandom | head -c 2 | od -An -tu1 | tr -d ' ')"
rm -f /tmp/sync_$$

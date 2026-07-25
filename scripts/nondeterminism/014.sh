F=$(mktemp -u)
mkfifo $F
(head -c 8 /dev/urandom | base64 > $F) &
(head -c 8 /dev/urandom | base64 > $F) &
(head -c 8 /dev/urandom | base64 > $F) &
(head -c 8 /dev/urandom | base64 > $F) &
cat $F
rm $F

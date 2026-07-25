P1=/tmp/.p1$$
P2=/tmp/.p2$$
mkfifo "$P1" "$P2" 2>/dev/null
exec 9>/tmp/.l$$
flock 9
C=$(od -An -N4 -tu4 < /dev/urandom | tr -d ' ')
(flock 10; A=$(od -An -N4 -tu4 < /dev/urandom | tr -d ' '); echo "$A" > "$P1") 10>/tmp/.l$$ &
(flock 10; B=$(od -An -N4 -tu4 < /dev/urandom | tr -d ' '); echo "$B" > "$P2") 10>/tmp/.l$$ &
read R1 < "$P1"
read R2 < "$P2"
echo "$C $R1 $R2"
rm -f "$P1" "$P2" /tmp/.l$$

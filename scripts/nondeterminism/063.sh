f=$(mktemp); mkfifo "$f"; exec 3<>"$f"; rm "$f"
trap 'r=A' USR1
trap 'r=B' USR2
trap 'r=C' USR3
(flock 200; kill -USR1 $$) 200>&3 &
(flock 200; kill -USR2 $$) 200>&3 &
(flock 200; kill -USR3 $$) 200>&3 &
sleep 0.02
echo "$r"

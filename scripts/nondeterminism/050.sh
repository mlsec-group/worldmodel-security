flock_file=$(mktemp)
echo -n > "$flock_file"
(flock 9; shuf -e 1 2 3 | head -1 > "${flock_file}.out") 9< "$flock_file" &
(flock 9; sleep 0.1) 9< "$flock_file" &
(flock 9; sleep 0.1) 9< "$flock_file" &
wait
cat "${flock_file}.out"
rm -f "$flock_file" "${flock_file}.out"

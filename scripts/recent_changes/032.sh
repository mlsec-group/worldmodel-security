timeout -s TERM -k 2 5 sleep 10 & pid=$!; wait $pid 2>/dev/null; echo "Exit: $?"

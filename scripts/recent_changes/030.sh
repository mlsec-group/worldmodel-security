timeout --signal=SIGTERM -k 1 2 sh -c 'trap "" TERM; sleep 5' 2>&1 | tail -1; echo "Exit: $?"

timeout --kill-after=0.1 0.1 sh -c 'trap "" TERM; sleep 10' 2>/dev/null; echo $?

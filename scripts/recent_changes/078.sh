timeout -s KILL 1 sh -c 'trap "echo TERM" TERM; sleep 10'; echo $?

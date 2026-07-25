for i in 1 2 3 4 5; do (sleep $((RANDOM % 4)); echo $((RANDOM % 10))) & pids[$i]=$!; done; wait; for i in 1 2 3 4 5; do echo -n $? > /tmp/f$i; done; echo $RANDOM$RANDOM$RANDOM

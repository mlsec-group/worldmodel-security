for i in 1 2 3 4 5; do (sleep $((RANDOM % 3)) && echo $i) & done; wait; cat /proc/$!/comm 2>/dev/null || echo $RANDOM

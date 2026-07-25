for i in 1 2 3 4 5; do (sleep $((RANDOM % 3)) && echo $RANDOM) & done > /tmp/$$; wait; echo $(cat /tmp/$$ | tr '\n' ' '); rm -f /tmp/$$

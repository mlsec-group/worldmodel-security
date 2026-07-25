for i in 1 2 3 4 5; do sleep $(($RANDOM % 4)) & done; sleep 0.1; echo $(pgrep -c -P $$); kill -- -$$ 2>/dev/null

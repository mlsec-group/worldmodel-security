for i in 1 2 3 4 5; do flock /tmp/flock$i cat /dev/urandom | head -c $RANDOM > /dev/null & done; echo $(pgrep -c -f "$0"); rm -f /tmp/flock*

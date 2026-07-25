timeout -v -s 0 1 sleep 10 2>&1 | grep -q "signal 0" && echo "0" || echo "EXIT"

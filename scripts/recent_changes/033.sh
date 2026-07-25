if timeout -v -s 0 1 sleep 100 2>&1 | grep -q "signal 0"; then echo "signal 0"; else echo "EXIT"; fi

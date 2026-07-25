mkfifo /tmp/$$.fifo; cat /tmp/$$.fifo & { echo -n a & echo -n b & echo -n c & echo -n d & wait; } > /tmp/$$.fifo; echo

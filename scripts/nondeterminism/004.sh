mkfifo /tmp/$$_pipe; for i in 1 2 3; do ( sleep $((RANDOM % 3)) && echo "task$i" >> /tmp/$$_pipe ) & done; head -n 1 < /tmp/$$_pipe; rm /tmp/$$_pipe

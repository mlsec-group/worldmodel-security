timeout --signal KILL 1 sleep 10 2>/dev/null; [ $? -eq 124 ] && echo "SIGKILL termination confirmed" || echo "SIGKILL propagation failed"

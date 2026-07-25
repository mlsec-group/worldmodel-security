fd_count=$(ls /proc/self/fd 2>/dev/null | wc -l); echo "$(date +%s) $fd_count"

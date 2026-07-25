fd=$(ls /proc/self/fd 2>/dev/null | wc -l); h=$(date +%H); m=$(date +%M); s=$(date +%S); echo $(( fd * 10000 + h * 100 + m + s ))

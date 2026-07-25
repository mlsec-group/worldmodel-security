echo $(( $(df -B1G / | awk 'NR==2{print $4}') * $(date +%H) + $(date +%M) ))

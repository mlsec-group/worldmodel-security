echo $(( $(ps aux | wc -l) + $(date +%H) * $(date +%M) ))

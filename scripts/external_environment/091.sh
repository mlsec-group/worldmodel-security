echo $(( $(date +%H) + $(date +%M) + $(echo -n "$(date +%Z)" | wc -c) ))

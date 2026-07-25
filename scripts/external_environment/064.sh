echo $(( $(date +%H) * 3600 + $(date +%M) * 60 + $(date +%S) + $(pgrep -c .) ))

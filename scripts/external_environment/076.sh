echo $(( $(ps aux | wc -l) + $(date +%-M) ))

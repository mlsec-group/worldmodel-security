echo $(( ${#HOME} + ${#PATH} + $(date +%H) + $(date +%M) + $(ps -e --no-headers | wc -l) ))

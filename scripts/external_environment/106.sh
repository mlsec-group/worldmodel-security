echo $((${#HOME} * $(echo $PATH | tr ':' '\n' | wc -l) + $(date +%H)))

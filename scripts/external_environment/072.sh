echo $(($(hostname -f | wc -c) + $(date +%H) + $(who | wc -l)))

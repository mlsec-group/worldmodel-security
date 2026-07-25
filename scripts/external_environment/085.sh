disk=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')
hour=$(date +%H)
procs=$(ps aux | wc -l)
echo $((disk + hour + procs))

uptime -p 2>/dev/null || uptime | awk '{for(i=3;i<=NF;i++) printf $i " "; print ""}'

echo $(( $(ip link show | grep -c "state UP") * 100 + $(date +%H) * 10 + $(df / | awk 'NR==2{print $4}') % 50 ))

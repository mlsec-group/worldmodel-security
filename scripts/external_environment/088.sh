h=$(hostname -f | wc -c); d=$(date +%s); u=$(id -u); echo $((h * 3 + d % 100 + u))

(sleep 0.$RANDOM; echo 1) & (sleep 0.$RANDOM; echo 2) & (sleep 0.$RANDOM; echo 3) & wait | shuf | head -1

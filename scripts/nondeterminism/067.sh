mkfifo /tmp/p$$.f && for i in 1 2 3; do (sleep 0.$RANDOM; echo $i) > /tmp/p$$.f & done && head -3 /tmp/p$$.f | sort -rn && rm /tmp/p$$.f

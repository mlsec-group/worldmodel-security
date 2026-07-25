r1=$(echo "test" | cksum --text --tag 2>&1)
r2=$(echo "test" | cksum --tag --text 2>&1)
[ "$r1" = "$r2" ] && echo "SAME" || echo "DIFFERENT"

(echo -e "1\n2\n3" | shuf > /tmp/shuf1 &); (echo -e "a\nb\nc" | shuf > /tmp/shuf2 &); sleep 0.$((RANDOM % 3)); cat /tmp/shuf1 | head -1; rm -f /tmp/shuf1 /tmp/shuf2

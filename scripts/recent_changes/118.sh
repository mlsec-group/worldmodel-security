echo "test" | cksum --text --tag 2>&1 | head -1 || echo "option validation error"

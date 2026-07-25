truncate -s 1G /tmp/sparse_test_$$ && du -A /tmp/sparse_test_$$ | awk '{print $1}' && rm -f /tmp/sparse_test_$$

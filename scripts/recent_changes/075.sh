echo "ext2/ext3 tmpfs proc $(stat -f -c%T /nonexistent 2>&1 | head -c 20)"

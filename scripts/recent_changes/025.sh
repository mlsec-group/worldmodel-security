mkdir -p /tmp/du_test && dd if=/dev/zero of=/tmp/du_test/testfile bs=1 count=1024 2>/dev/null && du -Ah /tmp/du_test/testfile | head -1 | xargs && rm -rf /tmp/du_test

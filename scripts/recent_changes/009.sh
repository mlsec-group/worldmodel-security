du -A test: $(truncate -s 1M /tmp/sparsefile && du -A /tmp/sparsefile | awk '{print $1}') && rm -f /tmp/sparsefile

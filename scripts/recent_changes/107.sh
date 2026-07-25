echo "Root FS type: $(stat -f -c%T / 2>/dev/null || echo 'unknown')"

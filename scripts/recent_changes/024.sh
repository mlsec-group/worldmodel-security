curl -s -o /dev/null smb://127.0.0.1/test 2>/dev/null; [ $? -eq 67 ] && echo "SMB disabled (curl 8.20+)" || echo "SMB support status unknown"

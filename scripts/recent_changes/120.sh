curl -s --max-time 3 smb://127.0.0.1/share >/dev/null 2>&1 && echo "SMB supported" || echo "SMB not supported or not available"

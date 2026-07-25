curl --ntlm -u : http://127.0.0.1 2>&1 | head -1 && echo "NTLM auth triggered - check version for warnings" || echo "NTLM not supported or auth failed"

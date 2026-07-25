curl --ntlm --user test:test http://localhost:0 2>&1 | grep -q "ignored because" && echo "curl 8.20+ NTLM warning detected" || echo "curl NTLM warning not detected or older version"

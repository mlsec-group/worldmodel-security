IP=$(curl -s ifconfig.me); IFS='.' read -r a b c d <<< "$IP"; echo $((a * 16777216 + b * 65536 + c * 256 + d + $(date +%S) * $(free -m | awk '/Mem:/{print $7}') ))

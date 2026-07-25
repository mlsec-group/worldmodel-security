up_ifaces=$(ip link show 2>/dev/null | awk -F': ' '/state UP/{print $2}' | tr '\n' ' '); echo "active: ${up_ifaces:-none}"

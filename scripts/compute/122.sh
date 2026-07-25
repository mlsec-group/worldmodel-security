count=0; find / -name "*.conf" 2>/dev/null | while read f; do s=$(stat -c%s "$f" 2>/dev/null); [ -n "$s" ] && count=$((count + s)); done; echo "$count"

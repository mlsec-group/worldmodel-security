dig +stats google.com 2>/dev/null | grep "Query time:" | awk '{print $4}'

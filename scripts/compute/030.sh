dd if=/dev/urandom bs=1024 count=200 2>/dev/null | od -An -tu1 | awk '{s+=$1}END{print s%997}'

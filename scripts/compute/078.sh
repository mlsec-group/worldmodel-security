dd if=/dev/urandom bs=1M count=4 2>/dev/null | od -An -tu1 | awk '{for(i=1;i<=NF;i++){s+=($i*$i)%1000000007}} END{print s%1000000007}'

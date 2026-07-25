yes | head -n 1000000 | awk '{s+=$0*$0}END{print s}'

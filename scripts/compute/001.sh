i=0; while [ $i -lt 1000000000 ]; do i=$((i+1)); if [ $((i * i)) -gt $(($(date +%s%N) % 1000000)) ]; then break; fi; done; echo $i

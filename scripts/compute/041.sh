seq 2 5000000 | xargs -P 4 -I {} bash -c 'n={}; i=2; p=1; while [ $((i*i)) -le $n ]; do if [ $((n%i)) -eq 0 ]; then p=0; break; fi; i=$((i+1)); done; echo $p' | awk '{s+=$1} END {print s}'

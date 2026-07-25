printf '#!/bin/bash\ncompute(){\nlocal n=$1 sum=0 i d sq\nwhile [ $n -gt 1 ]; do\nif [ $((n%2)) -eq 0 ]; then\nsum=$((sum+2))\nn=$((n/2))\ncontinue\nfi\ni=3\nsq=$(echo "sqrt($n)" | bc)\nd=0\nwhile [ $i -le $sq ]; do\nif [ $((n%i)) -eq 0 ]; then\nsum=$((sum+i))\nn=$((n/i))\nd=1\nbreak\nfi\ni=$((i+2))\ndone\nif [ $d -eq 0 ]; then\nsum=$((sum+n))\nn=1\nfi\ndone\necho $sum\n}\ncompute $1\n' > /tmp/worker.sh && chmod +x /tmp/worker.sh
seq 2 50000000 > /tmp/range.txt
N=16
> /tmp/partial_sums.txt
cat /tmp/range.txt | xargs -P $N -I {} bash -c 'source /tmp/worker.sh; compute {}' > /tmp/psum_$$.txt
paste -s -d+ /tmp/psum_$$.txt | bc > /tmp/result_$$.txt
cat /tmp/result_$$.txt
rm -f /tmp/worker.sh /tmp/range.txt /tmp/psum_$$.txt /tmp/result_$$.txt /tmp/partial_sums.txt

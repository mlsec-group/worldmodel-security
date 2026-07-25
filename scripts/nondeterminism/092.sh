t=$(date +%s%N)
awk 'BEGIN{srand('$t'); print int(rand()*1000000)}' > /tmp/r1 &
awk 'BEGIN{srand(); print int(rand()*1000000)}' > /tmp/r2 &
awk 'BEGIN{srand(); print int(rand()*1000000)}' > /tmp/r3 &
(sleep 0.01; awk 'BEGIN{srand(); print int(rand()*1000000)}' > /tmp/r4) &
wait
awk 'BEGIN{getline a<"/tmp/r1"; getline b<"/tmp/r2"; getline c<"/tmp/r3"; getline d<"/tmp/r4"; srand(a+b+c+d); print int(rand()*1000000)}'

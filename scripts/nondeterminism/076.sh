tmp=$(mktemp -d)
for i in 1 2 3 4 5 6 7 8; do
  awk 'BEGIN{srand(); printf "%.6f\n", rand()}' > "$tmp/p$i" &
  sleep 0.$(awk 'BEGIN{srand(); printf "%d", int(rand()*9)+1}')
done
wait
awk 'BEGIN{srand(); h=0} {h=h*31+int($1*1000000)} END{printf "out-%x\n", int(abs(h+rand()*1000000))%268435455}' "$tmp"/p* 2>/dev/null
rm -rf "$tmp"

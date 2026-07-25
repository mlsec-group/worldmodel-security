p=$(ps aux | wc -l)
h=$(date +%H)
m=$(date +%M)
echo $((p + 10#$h + 10#$m))

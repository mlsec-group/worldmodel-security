FD=$(ls /proc/self/fd | wc -l)
SEC=$(date +%S)
PROC=$(ls /proc | grep -c "^[0-9]")
echo $(( (FD * SEC) / (PROC + 1) ))

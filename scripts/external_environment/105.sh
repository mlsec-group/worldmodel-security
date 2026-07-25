IP=$(curl -s ifconfig.me)
IP_NUM=$(echo $IP | tr -d '.')
EPOCH=$(date +%s)
echo $(( (IP_NUM % 999999) + (EPOCH % 999999) ))

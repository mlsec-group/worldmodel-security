free -m | awk '/^Mem:/{printf "%d%%\n", $3/$2*100}'

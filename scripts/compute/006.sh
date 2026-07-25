yes | head -n 100000 | cksum | awk '{print $1}'

ip link show eth0 | grep -o 'state [A-Z]*' | cut -d' ' -f2

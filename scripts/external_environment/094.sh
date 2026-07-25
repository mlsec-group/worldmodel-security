k1=$(uname -r | awk -F. '{print $1}'); k2=$(uname -r | awk -F. '{print $2}'); echo $(( k1 * 100 + k2 + $(date +%s) % 60 ))

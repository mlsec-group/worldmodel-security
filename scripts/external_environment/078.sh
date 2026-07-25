a=$(uname -r | cut -d. -f1); b=$(uname -r | cut -d. -f2); c=$(uname -r | cut -d. -f3 | sed 's/[^0-9].*//'); t=$(date +%s); echo "$(( a * 10000 + b * 1000 + ${c:-0} * 100 + t % 10000 ))"

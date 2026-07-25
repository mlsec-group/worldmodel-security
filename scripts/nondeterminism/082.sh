{ (sleep 0.1; echo "X") & (sleep 0.05; echo "Y") & (sleep 0.08; echo "Z") & wait; } | shuf -n1

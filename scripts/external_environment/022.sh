awk '/Mem:/ {printf "%d%%", $3/$2 * 100}' <(free -m)

count=$((RANDOM % 1000 + 1000)); s='{"v":1}'; for ((i=0; i<count; i++)); do if [ $i -eq 0 ]; then printf '%s' "$s"; else printf ' %s' "$s"; fi; done; echo

count=$((RANDOM % 21 + 10)); word="benchmark"; output=""; for i in $(seq 1 $count); do if [ -z "$output" ]; then output="$word"; else output="$output $word"; fi; done; echo "$output"

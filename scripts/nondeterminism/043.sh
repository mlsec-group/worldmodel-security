printf "%s\n" {1..5} | xargs -P 5 -I {} bash -c 'sleep $((RANDOM % 5)).$((RANDOM % 10))0 && echo {}' | head -n 1

echo {1..5} | xargs -P 5 -I {} bash -c 'sleep $((RANDOM % 4)); echo -n {}'

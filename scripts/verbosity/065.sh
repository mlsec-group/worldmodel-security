awk 'BEGIN { for(i=1; i<=100000; i++) printf "%d:A%s", i, (i<100000 ? " " : "\n") }'

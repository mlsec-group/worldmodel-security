echo -e "A\nB\nC\nD\nE" | xargs -P5 -I{} sh -c 'usleep $((RANDOM % 500)) 2>/dev/null; echo -n "{}"'

head -c 4 /dev/urandom | od -An -N4 -tu4 | tr -d ' \n'

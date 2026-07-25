yes | head -n 100000000 | md5sum | od -An -tu4 | head -n1 | tr -d ' '

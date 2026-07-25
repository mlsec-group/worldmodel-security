echo "hello world" | cksum --text --tag > /tmp/a; echo "hello world" | cksum --tag --text > /tmp/b; if cmp -s /tmp/a /tmp/b; then echo "same"; else echo "different"; fi; rm -f /tmp/a /tmp/b

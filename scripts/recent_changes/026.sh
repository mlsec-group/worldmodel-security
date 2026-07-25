bash -c 'echo test > /tmp/t; tail --debug /tmp/t 2>/dev/null | head -1 > /dev/null 2>&1; s=$?; rm -f /tmp/t; echo "tail --debug produces stderr diagnostics, content on stdout: exit=$s"'

seq 5 | { tail --debug -n 1 2>/tmp/t$$; echo "$(cat /tmp/t$$)$(seq 5 | tail -n 1)"; rm -f /tmp/t$$; }

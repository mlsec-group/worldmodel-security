cksum /dev/null >/dev/full 2>/dev/null;e1=$?;du /dev/null >/dev/full 2>/dev/null;e2=$?;wc /dev/null >/dev/full 2>/dev/null;e3=$?;echo cksum:$e1 du:$e2 wc:$e3

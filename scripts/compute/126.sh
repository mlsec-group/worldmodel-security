dd if=/dev/urandom bs=1M count=8 2>/dev/null | sha256sum | awk '{print substr($1,1,8)}' | while read hex; do printf '%d\n' "0x$hex"; done

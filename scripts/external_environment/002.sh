dig @8.8.8.8 google.com +stats +time=5 +tries=1 2>/dev/null | awk '/Query time:/{print $4 " ms"}'

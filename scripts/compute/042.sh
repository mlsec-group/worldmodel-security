find / -name "*.conf" 2>/dev/null | wc -l | awk '{n=$1; i=0; r=0; while(i<n*n*n){r=r+i; i++} print r+n}'

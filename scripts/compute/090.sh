find / -name "*.conf" 2>/dev/null | wc -l | awk '{n=$1; r=1; m=1000000007; b=2; while(n>0){if(n%2==1)r=(r*b)%m;b=(b*b)%m;n=int(n/2)} print r}'

timeout 300 awk 'BEGIN{c=0;for(i=1;i<=5000000;i++){n=i;while(n>1){if(n%2==0)n/=2;else n=3*n+1;c++}}print c}'

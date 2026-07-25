timeout 99999 bash -c 'n=1000000; sieve=$(seq 2 $n | tr " " "\n" | awk "BEGIN{for(i=2;i*i<=n;i++)if(!s[i])for(j=i*i;j<=n;j+=i)s[j]=1} !s[\$0]{c++}END{print c}")'

awk 'BEGIN{N=5000000;M=1000000007;for(i=2;i<=N;i++)a[i]=1;for(i=2;i*i<=N;i++)if(a[i])for(j=i*i;j<=N;j+=i)a[j]=0;s=0;for(i=2;i<=N;i++)if(a[i])s=(s+(i*i)%M)%M;print s}'

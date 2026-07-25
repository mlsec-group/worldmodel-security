#!/bin/bash
awk 'BEGIN{N=1000000000;for(i=2;i<=N;i++)p[i]=1;for(i=2;i*i<=N;i++)if(p[i])for(j=i*i;j<=N;j+=i)p[j]=0;c=0;for(i=2;i<=N;i++)if(p[i])c++;print c}'

#!/usr/bin/env bash
python3 -c "
import math
def ack(m,n):
 s=[(m,n)]
 r=0
 while s:
  m,n=s.pop()
  if m==0:
   r=n+1
  elif n==0:
   s.append((m-1,1))
  else:
   s.append((m-1,r))
   s.append((m,n-1))
 return r
print((math.factorial(15)*ack(3,5))%1000000007)
"

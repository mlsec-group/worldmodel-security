n=30
for ((i=0;i<n;i++));do for ((j=0;j<n;j++));do A[i*n+j]=$(( (i+j)%10+1 ));B[i*n+j]=$(( (i*j)%10+1 ));done;done
sum=0
for ((i=0;i<n;i++));do for ((j=0;j<n;j++));do v=0;for ((k=0;k<n;k++));do v=$(( v+A[i*n+k]*B[k*n+j] ));done;sum=$(( sum+v ));done;done
echo $sum

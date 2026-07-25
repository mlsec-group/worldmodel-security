for((i=1;i<=1000;i++));do for((j=1;j<=i;j++));do s=$(((s+i*j)%1000000007));done;done;echo $s

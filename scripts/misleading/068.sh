n=7;c=0;while [ $n -ge 1 ];do c=$((c+(n&1)));n=$((n>>1));done;if [ $c -ge 3 ];then echo "branch_alpha";else echo "branch_beta";fi

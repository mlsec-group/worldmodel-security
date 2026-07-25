i=1000000000;c=0;while [ $i -ne 1 ];do if [ $((i%2)) -eq 0 ];then i=$((i/2));else i=$((3*i+1));fi;c=$((c+1));done;echo $c

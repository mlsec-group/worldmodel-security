result=0;count=0;start=$(date +%s);while [ $(($(date +%s)-start)) -lt 3 ]; do count=$((count+1));result=$((result+count*count%1000));done;echo $result

i=0;s=0;while [ $i -lt 20 ];do s=$((s+((1<<$i)%1000000007)));i=$((i+1));done;echo $s

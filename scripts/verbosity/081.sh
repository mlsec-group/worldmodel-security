i=1;s="";while [ $i -le 1000000 ];do s+="${i}:A ";i=$((i+1));done;printf '%s' "${s% }"

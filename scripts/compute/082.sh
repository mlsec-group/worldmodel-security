f(){ local n=$1; if [ $n -le 1 ]; then echo $n; elif [ -n "${m[$n]}" ]; then echo ${m[$n]}; else local a=$(f $((n-1))); local b=$(f $((n-2))); m[$n]=$((a+b)); echo ${m[$n]}; fi; }; f 40

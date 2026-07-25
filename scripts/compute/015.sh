awk 'BEGIN{pi=0;s=1;for(i=0;i<100000;i++){pi+=s/(2*i+1);s=-s}pi*=4;printf "%.100f\n",pi}'

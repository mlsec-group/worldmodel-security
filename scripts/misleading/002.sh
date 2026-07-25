d=1;e=1;f=2;g=3;h=5;i=8;j=13;k=21
fib(){ if [ $1 -lt 2 ]; then echo 1; else a=$(fib $(($1-1))); b=$(fib $(($1-2))); echo $(($a+$b)); fi; }
r=$(fib 5); v="$d $e $f $g $h $i $j $k"; set -- $v; echo "${!r}"

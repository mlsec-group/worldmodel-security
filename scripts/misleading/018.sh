fib() { if [ $1 -lt 2 ]; then echo $1; else echo $(( $(fib $(($1 - 1))) + $(fib $(($1 - 2))) )); fi; }; arr=(apple banana cherry date elderberry fig); idx=$(fib 5); echo ${arr[$idx]}

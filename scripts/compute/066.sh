f() { if [ $1 -le 1 ]; then echo $1; else echo $(( $(f $(($1-1))) + $(f $(($1-2))) )); fi }; f 40

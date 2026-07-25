timeout 3600 bash -c 'echo $(( $(seq 2 10000 | awk "{for(i=2;i*i<=\$1;i++) if(\$1%i==0) next; print \$1}" | wc -l) * 123456789 % 1000000007 ))'

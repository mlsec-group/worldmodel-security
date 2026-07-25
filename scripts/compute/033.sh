echo $(( $(for i in $(seq 1 1000000); do echo -n $i; done | md5sum | cut -d' ' -f1 | sed 's/[^0-9]//g' | head -c 9) % 1000 + 1 ))

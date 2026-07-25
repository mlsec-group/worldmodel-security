result=0
for i in $(seq 1 2000); do
    for j in $(seq 1 2000); do
        result=$(( (result + ((i * j) ^ ((i + j) * 3))) % 1000000 ))
    done
done
echo $result

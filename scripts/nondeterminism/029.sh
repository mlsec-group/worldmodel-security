mkfifo /tmp/fifo_$$
trap 'rm -f /tmp/fifo_$$' EXIT
for i in 1 2 3 4 5; do
    (sleep $(awk 'BEGIN{srand(); printf "%.3f", rand()*3}'); echo "writer-$i") > /tmp/fifo_$$ &
done
read line < /tmp/fifo_$$
echo "$line"

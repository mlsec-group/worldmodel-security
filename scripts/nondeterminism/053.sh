rm -f /tmp/p_$$ /tmp/lk_$$
mkfifo /tmp/p_$$
touch /tmp/lk_$$
{
    sleep 0.$((RANDOM % 10))
    flock -x /tmp/lk_$$
    echo -n "A"
} > /tmp/p_$$ &
{
    sleep 0.$((RANDOM % 10))
    flock -x /tmp/lk_$$
    echo -n "B"
} > /tmp/p_$$ &
cat /tmp/p_$$
wait
rm -f /tmp/p_$$ /tmp/lk_$$

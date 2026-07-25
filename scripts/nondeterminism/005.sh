mkfifo /tmp/p_$$.tmp
echo A > /tmp/p_$$.tmp &
echo B > /tmp/p_$$.tmp &
echo C > /tmp/p_$$.tmp &
head -1 /tmp/p_$$.tmp
rm /tmp/p_$$.tmp

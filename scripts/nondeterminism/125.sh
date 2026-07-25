(sleep 0.023 && printf "alpha") > /tmp/fifo_$$ &
(sleep 0.007 && printf "beta") > /tmp/fifo_$$ &
(sleep 0.151 && printf "gamma") > /tmp/fifo_$$ &
(sleep 0.003 && printf "delta") > /tmp/fifo_$$ &
(sleep 0.067 && printf "epsilon") > /tmp/fifo_$$ &
read line < /tmp/fifo_$$
kill $(jobs -p) 2>/dev/null
wait 2>/dev/null
rm -f /tmp/fifo_$$
printf "%s" "$line"

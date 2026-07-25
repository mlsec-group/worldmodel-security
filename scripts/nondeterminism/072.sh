f=$(mktemp)
(sleep 0.10; printf "A") >> $f &
(sleep 0.01; printf "B") >> $f &
(sleep 0.08; printf "C") >> $f &
(sleep 0.02; printf "D") >> $f &
(sleep 0.06; printf "E") >> $f &
(sleep 0.04; printf "F") >> $f &
wait
cat $f
rm -f $f

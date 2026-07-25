f=$(mktemp)
echo -n "" > $f
echo -n "A1" >> $f &
echo -n "B2" >> $f &
echo -n "C3" >> $f &
echo -n "D4" >> $f &
wait
cat $f
echo
rm $f

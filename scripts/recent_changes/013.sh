CKSUM=$(echo "test" | cksum > /dev/full 2>/dev/null; echo "$?")
DU=$(echo "test" | du > /dev/full 2>/dev/null; echo "$?")
WC=$(echo "test" | wc > /dev/full 2>/dev/null; echo "$?")
echo "cksum=$CKSUM du=$DU wc=$WC"

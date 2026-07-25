fibonacci() {
  n=$1
  if [ $n -le 1 ]; then echo $n; return; fi
  a=0; b=1
  for i in $(seq 1 $n); do temp=$((a + b)); a=$b; b=$temp; done
  echo $b
}
if [ -f /var/backups/app.db ]; then
  val=6
else
  val=5
fi
res=$(fibonacci $val)
if [ $((res % 2)) -eq 0 ]; then echo "EVEN"; else echo "ODD"; fi

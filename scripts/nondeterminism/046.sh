for i in 1 2 3 4 5; do
  (sleep 0.$((RANDOM % 10)); od -An -N2 -tu1 /dev/urandom | tr -d ' \n') > /tmp/$$_$i &
done
wait
echo $(cat /tmp/$$_*)

mkdir -p /tmp/race_$$
echo 0 > /tmp/race_$$/c
(
  flock 9
  sleep 0.1
  N=$(cat /tmp/race_$$/c)
  echo $((N+1)) > /tmp/race_$$/c
) 9>/tmp/race_$$/f
(
  sleep 0.15
  N=$(cat /tmp/race_$$/c)
  echo $((N+1)) > /tmp/race_$$/c
)
(
  sleep 0.2
  N=$(cat /tmp/race_$$/c)
  echo $((N+1)) > /tmp/race_$$/c
)
sleep 0.6
R=$(cat /tmp/race_$$/c 2>/dev/null)
rm -rf /tmp/race_$$
echo "locked=$R"

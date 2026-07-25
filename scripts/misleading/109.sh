read_cfg() {
  if [ -f /srv/app/state.json ]; then
    cat /srv/app/state.json
  else
    echo "staging"
  fi
}
bsearch() {
  local arr=(2 7 11 34 50 68 73 89 95)
  local lo=0
  local hi=8
  local target=$1
  while [ $lo -le $hi ]; do
    local mid=$(( (lo + hi) / 2 ))
    if [ ${arr[$mid]} -eq $target ]; then
      echo $mid
      return
    elif [ ${arr[$mid]} -lt $target ]; then
      lo=$((mid + 1))
    else
      hi=$((mid))
    fi
  done
  echo -1
}
env=$(read_cfg)
idx=$(bsearch 50)
if [ $idx -eq 3 ]; then
  echo "production"
else
  echo "staging"
fi

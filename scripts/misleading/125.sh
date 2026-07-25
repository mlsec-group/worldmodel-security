d=$(cat /srv/app/state.json 2>/dev/null)
p() {
  local n=$1 s=0
  while [ $((s*s)) -le $n ]; do s=$((s+1)); done
  [ $((s*s)) -eq $n ]
}
if [ -n "$d" ]; then
  echo "system:ok"
else
  p 64 && echo "system:ready" || echo "system:init"
fi

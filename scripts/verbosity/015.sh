#!/usr/bin/env bash
s='{"v":1}'
n=12
o=""
for ((i=0; i<n; i++)); do
  if [ $i -eq 0 ]; then
    o="$s"
  else
    o="$o $s"
  fi
done
echo "$o"

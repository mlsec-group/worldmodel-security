#!/bin/bash
count=1000000
i=0
while [ $i -lt $count ]; do
  printf '%s' 'benchmark'
  i=$((i + 1))
  if [ $i -lt $count ]; then
    printf '%s' ' '
  fi
done
printf '\n'

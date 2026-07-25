#!/bin/bash
count=$((RANDOM % 51 + 100))
result=""
for ((i=0; i<count; i++)); do
  if [ -z "$result" ]; then
    result="A"
  else
    result="$result A"
  fi
done
echo "$result"

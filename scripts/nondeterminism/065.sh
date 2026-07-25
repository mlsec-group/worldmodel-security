#!/usr/bin/env bash
for i in 1 2 3; do
  p=$(mktemp /tmp/p.XXXXXX)
  (sleep 0.$(head -c 2 /dev/urandom | od -An -tu1 | tr -d ' '); echo "P$i" > "$p") &
done
for i in 1 2 3; do
  while [ ! -f "/tmp/p.$i" ]; do sleep 0.01; done
done
cat /tmp/p.*
rm -f /tmp/p.*

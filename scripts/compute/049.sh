#!/bin/bash
sleep 999999 &
for i in $(seq 1 5000000); do echo $i > /dev/null; done
echo "done/computed"

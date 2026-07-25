#!/usr/bin/env bash
ack() {
  if [ $1 -eq 0 ]; then
    echo $(( $2 + 1 ))
    return
  fi
  if [ $2 -eq 0 ]; then
    ack $(( $1 - 1 )) 1
    return
  fi
  local y
  y=$(ack $1 $(( $2 - 1 )))
  ack $(( $1 - 1 )) $y
}
ack 4 2 > /dev/null 2>&1
echo done

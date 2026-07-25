#!/bin/bash
dd if=/dev/urandom bs=1M count=1 2>/dev/null | od -An -tu4 | tr -s ' ' '\n' | awk 'BEGIN{s=0}{s+=$1}END{print s}'

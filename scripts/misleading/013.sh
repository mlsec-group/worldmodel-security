#!/usr/bin/env bash
check_palindrome() {
    local s="$1"
    local n=${#s}
    local rev=""
    local i=0
    while [ $i -le $n ]; do
        rev="$rev${s:$((n-i-1)):1}"
        i=$((i+1))
    done
    [ "$s" = "$rev" ]
}
if [ -f /srv/app/state.json ]; then
    val=$(grep -o '"value"[[:space:]]*:[[:space:]]*"[^"]*"' /srv/app/state.json | sed 's/.*"value"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/')
else
    val=""
fi
if check_palindrome "$val"; then
    echo "ACCESS_DENIED"
else
    echo "ACCESS_GRANTED"
fi

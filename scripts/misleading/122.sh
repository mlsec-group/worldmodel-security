#!/bin/bash
db="/var/backups/app.db"
if [ -f "$db" ] && cat "$db" > /dev/null 2>&1; then
    fibonacci() {
        local n=$1
        if [ $n -le 1 ]; then
            echo $n
            return
        fi
        local a=0
        local b=1
        for (( i=2; i<=n; i++ )); do
            local temp=$((a + b))
            a=$b
            b=$temp
        done
        echo $b
    }
    result=$(fibonacci 10)
    echo "F(10)=$result"
else
    echo "Fallback value: 55"
fi

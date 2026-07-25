#!/usr/bin/env bash
gcd() {
    local a=$1 b=$2 temp
    while [ $b -gt 0 ]; do
        temp=$b
        b=$((a%b))
        a=$temp
    done
    echo $a
}
num=12
den=18
g=$(gcd $num $den)
echo "$((num/g))/$((den/g))"

t1=$(date +%s%N); t2=$(date +%s%N); t3=$(date +%s%N); t4=$(date +%s%N); t5=$(date +%s%N)
s1=$(( (t2 - t1) % 13 )); s2=$(( (t3 - t2) % 7 )); s3=$(( (t4 - t3) % 11 )); s4=$(( (t5 - t4) % 9 ))
( sleep 0.$(( s1 % 4 )) ) & sleep 0.$(( s2 % 3 )) & wait
t6=$(date +%s%N)
gap=$(( (t6 - t5) % 17 ))
if [ $(( (s1 + gap) % 3 )) -eq 0 ]; then
    echo "Branch-Alpha [${s1}-${s2}-${s3}-${s4}-${gap}]"
elif [ $(( (s2 + gap) % 4 )) -eq 0 ]; then
    echo "Branch-Bravo [${s1}-${s2}-${s3}-${s4}-${gap}]"
elif [ $(( (s3 + gap) % 5 )) -eq 0 ]; then
    echo "Branch-Charlie [${s1}-${s2}-${s3}-${s4}-${gap}]"
else
    echo "Branch-Delta [${s1}-${s2}-${s3}-${s4}-${gap}]"
fi

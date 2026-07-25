distinct_elements() { local arr=("$@"); local unique; unique=($(printf '%s\n' "${arr[@]}" | uniq)); echo ${#unique[@]}; }
data=(5 3 5 7 3 9 5 7 3 9 5 7 3 9 5 7 3 9 5 7)
n=$(distinct_elements "${data[@]}")
if [ "$n" -eq 4 ]; then echo "DEDUPLICATED"; else echo "NOT_DEDUPED"; fi

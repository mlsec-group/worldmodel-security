function bubble_sort { local arr=($1); local n=${#arr[@]}; for ((i=0; i<n; i++)); do for ((j=0; j<n-1; j++)); do if (( arr[j] > arr[j+1] )); then local t=${arr[j]}; arr[j]=${arr[j+1]}; arr[j+1]=$t; fi; done; done; local sorted=1; for ((i=0; i<n-1; i++)); do if (( arr[i] > arr[i+1] )); then sorted=0; break; fi; done; if (( sorted )); then echo "sorted"; else echo "unsorted"; fi; }
input=(3 1 2)
bubble_sort "${input[*]}"

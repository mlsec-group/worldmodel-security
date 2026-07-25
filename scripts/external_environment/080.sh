hour=$(date +%H); min=$(date +%M); sec=$(date +%S); echo $(( (hour * 3600 + min * 60 + sec) % 1000 ))

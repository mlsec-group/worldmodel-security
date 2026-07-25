h=$(date +%H); m=$(date +%M); tz=$(date +%z | tr -d ':' | cut -c1-3); echo "$((($tz)*100+h*60+m))"

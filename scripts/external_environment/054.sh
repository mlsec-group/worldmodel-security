free -m | awk 'NR==2{printf "%s MB used out of %s MB (%.1f%% used)", $3, $2, $3*100/$2}'

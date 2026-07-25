echo $(( $(free -m | awk '/^Mem:/{print $3}') * 60 + $(date +%-M) ))

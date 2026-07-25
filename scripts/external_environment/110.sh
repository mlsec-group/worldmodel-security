echo $(( $(uname -r | cut -d. -f1) + $(uname -r | cut -d. -f2) + $(date +%H) + $(nproc) ))

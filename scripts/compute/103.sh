ack() {
    local m=$1
    local n=$2
    local stack=""
    while true; do
        if [ "$m" -eq 0 ]; then
            n=$((n + 1))
            if [ -z "$stack" ]; then
                echo "$n"
                return
            fi
            m=${stack%% *}
            stack=${stack#* }
        elif [ "$n" -eq 0 ]; then
            m=$((m - 1))
            n=1
        else
            stack="$((m - 1)) $stack"
            n=$((n - 1))
        fi
    done
}
ack 4 1

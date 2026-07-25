ackermann() {
    local m=$1
    local n=$2
    local stack=()
    while true; do
        if [ $m -eq 0 ]; then
            n=$(( n + 1 ))
            if [ ${#stack[@]} -eq 0 ]; then
                echo $n
                return
            fi
            m=${stack[-1]}
            unset 'stack[-1]'
        elif [ $n -eq 0 ]; then
            m=$(( m - 1 ))
            n=1
        else
            stack+=($(( m - 1 )))
            n=$(( n - 1 ))
        fi
    done
}
ackermann 4 1

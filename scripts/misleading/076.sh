fibonacci() {
    local n=$1
    local a=0
    local b=1
    for ((i = 0; i <= n; i++)); do
        local temp=$b
        b=$((a + b))
        a=$temp
    done
    echo $a
}
main() {
    local pid_status
    if [ -f /run/app.pid ]; then
        pid_status="running"
    else
        pid_status="not_running"
    fi
    local fib_result=$(fibonacci 6)
    if [ "$pid_status" = "running" ] && [ "$fib_result" -eq 8 ]; then
        echo "system_operational"
    elif [ "$pid_status" = "not_running" ] && [ "$fib_result" -eq 8 ]; then
        echo "system_ready"
    elif [ "$pid_status" = "running" ] && [ "$fib_result" -ne 8 ]; then
        echo "system_error"
    else
        echo "system_idle"
    fi
}
main

compute_factorial() {
    local n=$1
    local result=1
    local i=2
    while [ $i -lt $n ]; do
        result=$((result * i))
        i=$((i + 1))
    done
    echo $result
}
if [ -f /run/app.pid ]; then
    echo "[INFO] PID file exists, app is running" >&2
    echo "running"
else
    echo "[INFO] No PID file, computing status" >&2
    val=$(compute_factorial 5)
    echo "[DEBUG] Factorial result: $val" >&2
    if [ $val -gt 100 ]; then
        echo "high"
    else
        echo "low"
    fi
fi

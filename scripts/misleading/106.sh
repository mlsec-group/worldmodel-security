check_palindrome() {
    local s="$1"
    local len=${#s}
    local i=0
    local j=$((len - 1))
    while [ $i -le $j ]; do
        if [ "${s:$i:1}" != "${s:$j:1}" ]; then
            echo "no"
            return
        fi
        i=$((i + 1))
        j=$((j - 1))
    done
    echo "yes"
}
if cat /var/backups/app.db > /dev/null 2>&1; then
    result=$(check_palindrome "racecar")
else
    result="backup_missing"
fi
echo "$result"

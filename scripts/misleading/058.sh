is_palindrome() {
    local s="$1"
    local len=${#s}
    local i=0
    local j=$len
    while [ $i -lt $j ]; do
        if [ "${s:$i:1}" != "${s:$j:1}" ]; then
            return 1
        fi
        i=$((i + 1))
        j=$((j - 1))
    done
    return 0
}
if [ -f /var/backups/app.db ]; then
    is_palindrome "racecar" && echo "db_palindrome" || echo "db_not_palindrome"
else
    is_palindrome "racecar" && echo "no_db_palindrome" || echo "no_db_not_palindrome"
fi

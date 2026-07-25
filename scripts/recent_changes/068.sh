if ! command -v ptx >/dev/null 2>&1; then echo "ptx not available"; exit 0; fi
result=""
for opt in "-t auto" "-t file" "-t stdin"; do
    for input in "test" "hello world" "foo bar baz"; do
        lines=$(echo "$input" | ptx $opt 2>/dev/null | wc -l)
        words=$(echo "$input" | wc -w)
        if [ "$lines" -eq "$words" ]; then
            result="${result}PASS"
        else
            result="${result}FAIL"
        fi
    done
done
echo "$result"

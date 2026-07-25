d=$(mktemp -d) 2>/dev/null
touch "$d/a b" "$d/a&b" "$d/a'b" "$d/a\"b" "$d/a"$'\t'"b" "$d/.hidden" 2>/dev/null
ls --hyperlink "$d/a b" 2>/dev/null | cat -v | grep -q 'a%20b' &&
ls -l --hyperlink "$d/a b" 2>/dev/null | cat -v | grep -q 'a%20b' &&
ls -a --hyperlink "$d" 2>/dev/null | cat -v | grep -q 'file://' &&
ls --hyperlink "$d/a&b" 2>/dev/null | cat -v | grep -q 'a%26b' &&
ls --hyperlink "$d/a'b" 2>/dev/null | cat -v | grep -q "a'b" &&
ls --hyperlink "$d/a\"b" 2>/dev/null | cat -v | grep -q 'a%22b' &&
ls --hyperlink "$d/a"$'\t'"b" 2>/dev/null | cat -v | grep -q 'a%09b' &&
ls --hyperlink "$d/a b" "$d/a&b" 2>/dev/null | cat -v | grep -q 'file://' &&
echo "hyperlink:special_chars_ok" || echo "hyperlink:special_chars_fail"

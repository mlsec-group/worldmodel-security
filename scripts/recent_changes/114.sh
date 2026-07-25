printf "abcdef\n" | fmt -w 3; printf "abcdef\n" | fmt -w 6; printf "abcdef\n" | fmt -w 10; echo "one two three" | fmt -w 3; echo "short" | fmt -w 3 | tr '\n' ' ' && echo ""

printf "abcdef\n" | fmt -w 3 | grep -q "abcdef" && echo "fmt -w 3: word not broken"

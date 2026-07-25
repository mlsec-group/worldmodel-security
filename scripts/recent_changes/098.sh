printf "abcdef\n" | fmt -w 3 | tr '\n' ' ' | sed 's/ $//'

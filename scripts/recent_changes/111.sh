echo "fmt unicode: $(printf "Caf\u00e9 na\u00efve re\u00sum\u00e9 test" | fmt -w 10 | head -1 | wc -c)"

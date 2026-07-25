a=$(printf "Hello世界\nテスト\n" | fmt -w 10 | wc -l); b=$(printf "Hello世界\nテスト\n" | fmt -u | wc -l); echo "fmt_w10:$a fmt_u:$b"

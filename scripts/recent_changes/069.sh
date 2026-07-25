f=$(mktemp)
echo -n X > "$f"
truncate -s 1M "$f"
cp "$f" "$f.c"
echo "sparse=$(test $(stat -c %b "$f.c") -lt 2048 && echo preserved || echo lost)"
rm -f "$f" "$f.c"

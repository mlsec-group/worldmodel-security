DIR=$(mktemp -d)
for i in $(seq 1 8); do
  (
    sleep "0.$((RANDOM % 100))"
    T=$(mktemp "$DIR/t_XXXXXX")
    echo "$i" > "$T"
    mv "$T" "$DIR/w"
  ) &
done
wait
cat "$DIR/w"
rm -rf "$DIR"

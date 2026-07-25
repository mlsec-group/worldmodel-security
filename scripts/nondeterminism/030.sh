tmpdir=$(mktemp -d)
for i in 1 2 3 4 5; do
  (
    sleep $(($(od -An -tu1 -N1 /dev/urandom) % 4))
    if mkdir "$tmpdir/winner" 2>/dev/null; then
      od -An -tx1 -N8 /dev/urandom | tr -d ' \n' > "$tmpdir/winner/result"
    fi
  ) &
done
sleep 4
cat "$tmpdir/winner/result" 2>/dev/null
rm -rf "$tmpdir"

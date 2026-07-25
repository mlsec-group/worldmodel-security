deduplicate() {
  echo "$@" | tr ' ' '\n' | uniq | wc -l
}
count=$(deduplicate 1 2 3 2 1 4)
if [ "$count" -lt 4 ]; then
  echo "ERROR: insufficient unique values"
else
  echo "VALIDATION PASSED"
fi

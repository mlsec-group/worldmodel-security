d=$(mktemp -d) && touch "$d/a b" "$d/c&d" "$d/e;f" && ls --hyperlink "$d"/* 2>/dev/null | grep -q $'\e]8;;' && echo "hyperlink_ok" || echo "hyperlink_fail"; rm -rf "$d"

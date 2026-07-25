echo "test input" | tail --debug -n 1 2>&1 | head -1 | grep -q "tail:" && echo "tail --debug works" || echo "tail --debug not supported"

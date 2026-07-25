{ (sleep 0.$((RANDOM % 9 + 1)); echo -n A) & (sleep 0.$((RANDOM % 9 + 1)); echo -n B) & (sleep 0.$((RANDOM % 9 + 1)); echo -n C) & (sleep 0.$((RANDOM % 9 + 1)); echo -n D) & (sleep 0.$((RANDOM % 9 + 1)); echo -n E) & wait; } | cat
echo

f() { sleep $((RANDOM % 3)); echo -n "$1"; }; f A & f B & f C & f D & f E & f F & f G & f H & wait; echo ""

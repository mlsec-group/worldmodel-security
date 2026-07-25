yes | head -n 1 | python3 -c "import sys; sys.stdout.write(str(sum(i**i for i in range(1,10001))))"

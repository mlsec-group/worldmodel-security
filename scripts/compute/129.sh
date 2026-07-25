echo $(python3 -c "import math; r=1
for i in range(1,10001): r=(r*i)%1000000007
print(r)")

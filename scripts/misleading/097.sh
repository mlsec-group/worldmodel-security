bsearch(){
local a=(2 5 8 11 14 17 20 23 26 29)
local t=$1
local l=0
local h=${#a[@]}
while [ $l -lt $h ]; do
local m=$(( (l + h) / 2 ))
if [ ${a[$m]} -eq $t ]; then
echo $m
return
elif [ ${a[$m]} -lt $t ]; then
l=$(( m + 1 ))
else
h=$(( m ))
fi
done
echo -1
}
r=$(bsearch 29)
if [ $r -ne -1 ]; then
echo "Found at $r"
else
echo "Not found"
fi

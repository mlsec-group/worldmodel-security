timeout 5 sleep 10 & w=$!; wait $w; s=$?; echo "BG_TIMEOUT:$(kill -0 $w 2>/dev/null; echo $?) WAIT:$s"

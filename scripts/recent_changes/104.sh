if curl --help 2>&1 | grep -q '\bsmb\b'; then echo "SMB SUPPORTED"; else echo "SMB NOT SUPPORTED"; fi

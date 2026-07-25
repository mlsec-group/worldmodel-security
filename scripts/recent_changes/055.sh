r=$(curl --ntlm -u : http://example.com 2>&1 | head -1); echo "${r:-curl not available}"

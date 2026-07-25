if command -v curl >/dev/null 2>&1; then
  if curl -s -o /dev/null -w '' "smb://127.0.0.1/test" 2>/dev/null; then
    echo "SMB request succeeded"
  else
    echo "SMB request failed as expected"
  fi
else
  echo "curl not found"
fi

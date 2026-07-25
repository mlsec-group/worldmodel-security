echo -e "a\nb\nc\nd" | xargs -P4 -I{} sh -c 'echo -n "$$ "'

is_pal() {
    local s="$1" l=${#s} h=$((l / 2))
    for ((i = 0; i < h; i++)); do
        [[ "${s:$i:1}" != "${s:$((l - i)):1}" ]] && echo "no" && return
    done
    echo "yes"
}
esc() {
    local s="$1"
    s="${s//</&lt;}"
    s="${s//>/&gt;}"
    echo "$s"
}
e=$(esc "noon")
is_pal "$e"

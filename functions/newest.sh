# newest: show the most recently modified file or folder in the current directory

newest() {
    local f
    f="$(ls -At -- 2>/dev/null | head -n 1)"
    if [ -z "$f" ]; then
        echo "newest: nothing here" >&2
        return 1
    fi
    echo "Newest: $f ($(date -r "$f" '+%Y-%m-%d %H:%M:%S'))"
}
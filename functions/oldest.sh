# oldest: show the least recently modified file/folder in the current directory

oldest() {
    local f
    f="$(ls -Atr -- 2>/dev/null | head -n 1)"
    if [ -z "$f" ]; then
        echo "oldest: nothing to see here :D" >&2
        return 1
    fi
    echo "Oldest: $f ($(date -r "$f" '+%Y-%m-%d $H:%M:%S'))"
}
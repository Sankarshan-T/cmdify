# biggest: list the largest files/folders in the current directory (default 10)
biggest() {
    local n="${1:-10}" out count
    case "$n" in
        ''|*[!0-9]*)
            echo "usage: biggest [count]" >&2
            return 1
            ;;
    esac
    out="$(du -sh -- ./* ./.[!.]* 2>/dev/null | sort -rh | head -n "$n")"
    if [ -z "$out" ]; then
        echo "biggest: nothing to list here" >&2
        return 1
    fi
    count="$(printf '%s\n' "$out" | wc -l)"
    echo "Here are the top $count biggest files and folders:"
    printf '%s\n' "$out"
}
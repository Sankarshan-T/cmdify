# goto: jump to a saved bookmark

goto() {
    local file="${CMDIFY_BOOKMARKS:-$HOME/.cmdify_bookmarks}"
    
    if [ $# -ne 1 ]; then
        echo "usage: goto <name>  (see: bookmark -l)" >&2
        return 1
    fi
    
    local dir
    dir="$(awk -F'\t' -v n="$1" '$1==n{print $2; exit}' "$file" 2>/dev/null)"
    
    if [ -z "$dir" ]; then
        echo "goto: no bookmark named '$1' (see: bookmark -l)" >&2
        return 1
    fi
    if [ ! -d "$dir" ]; then
        echo "goto: $dir no longer exists" >&2
        return 1
    fi
    
    cd -- "$dir" && pwd
}

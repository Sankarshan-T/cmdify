# sizeof: show the total size of files or folders sizeof <path>...

sizeof() {
    if [ $# -eq 0 ]; then
        echo "usage: sizeof <file|dir>..." >&2
        return 1
    fi
    
    local f status=0
    
    for f in "$@"; do
        if [ ! -e "$f" ] && [ ! -L "$f" ]; then
            echo "cmdify sizeof: $f no such file or directory??!!" >&2
            status=1
            continue
        fi
        du -sh -- "$f" 2>/dev/null | awk -v n="$f" '{ printf "%s  %s\n", $1, n }'
    done
    return "$status"
}
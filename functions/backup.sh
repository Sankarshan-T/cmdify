# backup: save a numbered backup copy of a file or folder

backup() {
    if [ $# -eq 0 ]; then
        echo "usage: backup <file|dir>..." >&2
        return 1
    fi
    
    local src dest n status=0
    for src in "$@"; do
        src="${src%/}"
        if [ ! -e "$src" ]; then
            echo "backup: $src: no such file or directory" >&2
            status=1
            continue
        fi
        
        n=1
        while [ -e "$src.bak.$n" ] || [ -L "$src.bak.$n" ]; do
            n=$((n + 1))
        done
        
        dest="$src.bak.$n"
        if cp -a -- "$src" "$dest"; then
            echo "Backed up $src -> $dest"
        else
            status=1
        fi
    done
    return "$status"
}
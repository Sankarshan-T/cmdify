# extract: unpack any common archive optionally into a folder with the flag -d

extract() {
    local dest="" file status=0
    
    if [ "${1:-}" = "-d" ]; then
        dest="${2:-}"
        if [ -z "$dest" ]; then
            echo "usage: extract [-d folder] <archive>..." >&2
            return 1
        fi
        shift 2
    fi
    
    if [ $# -eq 0 ]; then
        echo "usage: extract [-d folder] <archive>..." >&2
        return 1
    fi
    
    if [ -n "$dest" ]; then
        mkdir -p -- "$dest" || return 1
    fi
    
    for file in "$@"; do
        if [ ! -f "$file" ]; then
            echo "extract: $file: no such file here " >&2
            status=1
            continue
        fi
        
        case "$file" in
            /*) ;;
            *) file="$PWD/$file" ;;
        esac
        
        echo "Extracting $(basename -- "$file")..."
        (
            [ -n "$dest" ] && cd -- "$dest"
            case "$file" in
                *.tar.gz|*.tgz)   tar -xzf "$file" ;;
                *.tar.bz2|*.tbz2) tar -xjf "$file" ;;
                *.tar.xz|*.txz)   tar -xJf "$file" ;;
                *.tar.zst)        tar --zstd -xf "$file" ;;
                *.tar)            tar -xf "$file" ;;
                *.zip|*.jar)      unzip -q "$file" ;;
                *.7z)             7z x -y "$file" >/dev/null ;;
                *.rar)            unrar x -inul "$file" ;;
                *.gz)             gunzip -k "$file" ;;
                *.bz2)            bunzip2 -k "$file" ;;
                *.xz)             unxz -k "$file" ;;
                *)                echo "cmdify extract: $file: unknown archive type" >&2; exit 2 ;;
            esac
        ) || status=1
    done
    return "$status"
}
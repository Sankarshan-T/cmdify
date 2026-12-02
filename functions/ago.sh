# ago: show how long ago a file or folder was last modified

ago() {
    if [ $# -eq 0 ]; then
        echo "usage: ago <file|folder>...." >&2
        return 1
    fi
    
    local f mtime now diff text status=0
    now="$(date +%s)"
    
    for f in "$@"; do
        if [ ! -e "$f" ] && [ ! -L "$f" ]; then
            echo "cmdify ago: $f - no such file or directory found" >&2
            status=1
            continue
        fi
        
        mtime="$(stat -c %Y -- "$f")"
        diff=$((now - mtime))
        [ "$diff" -lt 0 ] && diff=0
        
        
        if   [ "$diff" -lt 60 ];       then text="$diff second(s)"
            elif [ "$diff" -lt 3600 ];     then text="$((diff / 60)) minute(s)"
            elif [ "$diff" -lt 86400 ];    then text="$((diff / 3600)) hour(s)"
            elif [ "$diff" -lt 2592000 ];  then text="$((diff / 86400)) day(s)"
            elif [ "$diff" -lt 31536000 ]; then text="$((diff / 2592000)) month(s)"
        else                                text="$((diff / 31536000)) year(s)"
        fi
        
        
        echo "'$f' was modified $text ago ($(date -d "@$mtime" '+%Y-%m-%d %H:%M:%S'))"
    done
    return "$status"
}

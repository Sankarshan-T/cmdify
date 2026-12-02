# hidden: list hidden files and folders on one line, separated by |

hidden() {
    local mode="all" label="Hidden files, folders" f
    case "${1:-}" in
        -D) mode="dirs";  label="Hidden folders"; shift ;;
        -F) mode="files"; label="Hidden files";   shift ;;
    esac
    
    local items=()
    for f in .[!.]* ..?*; do
        [ -e "$f" ] || [ -L "$f" ] || continue
        case "$mode" in
            dirs)  [ -d "$f" ] || continue ;;
            files) [ -d "$f" ] && continue ;;
        esac
        items+=("$f")
    done
    
    if [ ${#items[@]} -eq 0 ]; then
        echo "No hidden items found."
        return 0
    fi
    
    echo "$label:"
    local out="" sep=""
    for f in "${items[@]}"; do
        out+="$sep$f"
        sep=" | "
    done
    echo "$out"
}
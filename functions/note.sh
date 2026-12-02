# note: save quick timestamped notes (note <text> | note | note -a | note -e | note -c)

note() {
    local file="${CMDIFY_NOTES:-$HOME/notes.txt}"
    
    case "${1:-}" in
        "")
            # shows last ten notess
            if [ ! -s  "$file" ]; then
                echo "no notes yet. add a new one with: note <text>"
                return 0
            fi
            echo "last notes:"
            tail -n 10 -- "$file"
        ;;
        -a|--all)
            if [ ! -s  "$file" ]; then
                echo "no notes yet."
                return 0
            fi
            cat -- "$file"
        ;;
        -e|--edit)
            "${EDITOR:-nano}" "$file"
        ;;
        -c|--clear)
            if [ ! -s "$file" ]; then
                echo "nothing to clear here :D"
                return 0
            fi
            local reply
            read -r -p "Delete all $(wc -l < "$file") notes? [y/N] " reply
            case "$reply" in
                [yY]|[yY][eE][sS]) : > "$file" && echo "Notes cleared." ;;
                *) echo "cancelled" ;;
            esac
        ;;
        *)
            printf '%s  %s\n' "$(date '+%Y-%m-%d %H:%M')" "$*" >> "$file" \
            && echo "Saved."
            
        ;;
    esac
}
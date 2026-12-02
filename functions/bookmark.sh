# bookmark: save directories by name and jump back (bookmark <name> | -l | -d <name> | <name> to jump)

bookmark() {
    local file="${CMDIFY_BOOKMARKS:-$HOME/.cmdify_bookmarks}"
    touch -- "$file" || return 1
    
    case "${1:-}" in
        "")
            echo "usage: bookmark <insert_name>       save the current directory as a bookmark" >&2
            echo "       bookmark -l           list all bookmarks" >&2
            echo "       bookmark -d <insert_name>    delete a existing bookmark" >&2
            echo "       goto <insert_name>           jump to an existing bookmark" >&2
            return 1
        ;;
        -l|--list)
            if [ ! -s "$file" ]; then
                echo "no bookmarks added yet, add one with: bookmark <name>"
                return 0
            fi
            echo "Bookmarks: "
            awk -F'\t' '{ printf " %-14s %s\n", $1, $2}' "$file"
        ;;
        -d|--delete)
            local name="${2:-}"
            if [ -z "$name" ]; then
                echo "usage: bookmark -d <name>" >&2
                return 1
            fi
            
            if ! awk -F'\t' -v n="$name" '$1==n{f=1} END{exit !f}' "$file"; then
                echo "bookmark: no bookmark with the name: '$name'" >&2
                return 1
            fi
            
            awk -F'\t' -v n="$name" '$1!=n' "$file" > "$file.tmp" && mv -- "$file.tmp" "$file"
            echo "deleted bookmark: '$name'"
        ;;
        -*)
            echo "cmdify bookmark: unknown option? $1" >&2
            return 1
        ;;
        *)
            local name="$1"
            case "$name" in
                *[[:space:]]*)
                    echo "bookmark: names can't contain spaces" >&2
                    return 1
                ;;
            esac
            
            awk -F'\t' -v n="$name" '$1!=n' "$file" > "$file.tmp"
            printf '%s\t%s\n' "$name" "$PWD" >> "$file.tmp"
            mv -- "$file.tmp" "$file"
            echo "bookmarked: '$name' :D -> $PWD"
        ;;
    esac
}
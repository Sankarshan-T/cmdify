# cmdify: manage cmdify (help | list | reload | unload) for stuff

cmdify() {
    case "${1:-help}" in
        help)
            local f line name desc
            local cyan=$'\e[1;36m'
            local green=$'\e[1;32m'
            local gray=$'\e[0;37m'
            local white=$'\e[0m'
            
            printf '%scmdify commands:%s\n' "$cyan" "$white"
            for f in "$CMDIFY_DIR"/functions/*.sh; do
                [ -r "$f" ] || continue
                IFS= read -r line < "$f"
                line="${line#\# }"
                name="${line%%:*}"
                desc="${line#*: }"
                printf ' %s%-14s%s %s%s%s\n' \
                "$green" "> $name" "$white" "$gray" "$desc" "$white"
            done
        ;;
        list)
            local f
            for f in "$CMDIFY_DIR"/functions/*.sh; do
                basename "$f" .sh
            done
        ;;
        reload)
            . "$HOME/.bashrc" && echo "reloaded ~/.bashrc"
        ;;
        unload)
            local f
            for f in "$CMDIFY_DIR"/functions/*.sh; do
                unset -f "$(basename "$f" .sh)"
            done
            echo "cmdify functions unloaded from this shell"
            echo "run 'source ~/.bashrc' to load them back."
        ;;
        *)
            echo "usage: cmdify [list|reload|unload]" >&2
            return 1
        ;;
    esac
}

# cmdify: manage cmdify (help | reload | check) for stuff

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
        reload)
            . "$HOME/.bashrc" && echo "reloaded ~/.bashrc"
        ;;
        check)
            local f bad=0
            for f in "$CMDIFY_DIR"/functions/*.sh; do
                if ! bash -n "$f" 2>/tmp/cmdify_check.err; then
                    echo "FAIL  $(basename "$f")"
                    sed 's/^/      /' /tmp/cmdify_check.err
                    bad=1
                fi
            done
            rm -f /tmp/cmdify_check.err
            
            if command -v shellcheck >/dev/null 2>&1; then
                shellcheck -S warning "$CMDIFY_DIR"/functions/*.sh || bad=1
            else
                echo "(install shellcheck for deeper checks: sudo apt install shellcheck)"
            fi
            
            [ "$bad" -eq 0 ] && echo "All command files look good."
            return "$bad"
        ;;
    esac
}

# cmdify: manage cmdify (list | reload | unload)  for stuff

cmdify() {
    case "${1:-list}" in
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

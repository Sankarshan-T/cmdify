# again: re-run the previous command, showing what it is first

again() {
    local prev="${_CMDIFY_AGAIN_AT:-}"
    _CMDIFY_AGAIN_AT="$HISTCMD"
    
    if [ -n "$prev" ] && [ "$HISTCMD" -le $((prev + 1)) ]; then
        echo "again: can't run again on again" >&2
        return 1
    fi
    
    local cmd
    cmd="$(fc -ln -1 -1 2>/dev/null)"
    cmd="${cmd#"${cmd%%[![:space:]]*}"}"
    
    case "$cmd" in
        again|again\ *) cmd="$(fc -ln -2 -2 2>/dev/null)"
        cmd="${cmd#"${cmd%%[![:space:]]*}"}" ;;
    esac
    
    if [ -z "$cmd" ]; then
        echo "again: no previous command found" >&2
        return 1
    fi
    
    local -a risky=(
        '(^|[[:space:];&|(])(rm|rmdir|shred|unlink|dd|truncate|mv)([[:space:]]|$)'
        '(^|[[:space:];&|(])(mkfs[.a-z0-9]*|fdisk|parted|wipefs)([[:space:]]|$)'
        '(^|[[:space:];&|(])(shutdown|reboot|poweroff|halt|kill|killall|pkill)([[:space:]]|$)'
        '(chmod|chown|chgrp)[[:space:]]+(-[a-zA-Z]*R|--recursive)'
        'find[[:space:]].*-delete'
        'git[[:space:]]+(reset[[:space:]]+--hard|clean)'
        'git[[:space:]]+push[[:space:]].*(-f|--force)'
        '(apt|apt-get)[[:space:]]+(remove|purge|autoremove)'
    )
    local p reply
    for p in "${risky[@]}"; do
        if [[ $cmd =~ $p ]]; then
            echo "again: the previous command looks destructive:" >&2
            echo "    $cmd" >&2
            read -r -p "Run it again anyway? [y/N] " reply
            case "$reply" in
                [yY]|[yY][eE][sS]) ;;
                *) echo "Cancelled."; return 1 ;;
            esac
            break
        fi
    done
    
    echo "Running previous command $cmd:"
    eval "$cmd"
}
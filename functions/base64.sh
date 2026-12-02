# base64: -e encodes the given text, -d decodes it

base64() {
    local mode="${1:-}"
    shift 2>/dev/null
    
    if { [ "$mode" != "-e" ] && [ "$mode" != "-d" ]; } || [ $# -eq 0 ]; then
        echo "usage: base64 -e|-d <text>" >&2
        return 1
    fi
    
    if [ "$mode" = "-e" ]; then
        printf '%s' "$*" | command base64 -w 0
        echo
    else
        printf '%s' "$*" | command base64 -d
        echo
    fi
}
# pjson: pretty-print JSON (usage: pjson '<json>' | pjson <file> | cmd | pjson)
pjson() {
    local input
    
    if [ $# -eq 0 ]; then
        if [ -t 0 ]; then
            echo "usage: pjson '<json>' | pjson <file> | <command> | pjson" >&2
            return 1
        fi
        input="$(cat)"
        elif [ -f "$1" ]; then
        input="$(cat -- "$1")"
    else
        input="$*"
    fi
    
    if command -v jq >/dev/null 2>&1; then
        printf '%s' "$input" | jq . || return 1
        elif command -v python3 >/dev/null 2>&1; then
        printf '%s' "$input" | python3 -m json.tool || return 1
    else
        echo "cmdify pjson: needs jq or python3" >&2
        return 1
    fi
}
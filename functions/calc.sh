# calc: for quick math

calc() {
    if [ $# -eq 0 ]; then
        echo "usage: calc <expression>   eg. calc 67*6+9" >&2
        return 1
    fi
    
    local expr="$*"
    
    case "$expr" in
        *[!0-9+\-*/%^\(\).\ x]*)
            echo "cmdify calc: unsupported characters in given expression" >&2
            return 1
        ;;
    esac
    expr="${expr//x/*}"
    
    local result
    
    if command -v bc >/dev/null 2>&1; then
        result="$(printf 'scale=4\n%s\n' "$expr" | bc -l 2>&1)" || {
            echo "cmdify calc: invalid expression" >&2
            return 1
        }
        case "$result" in
            *error*|*syntax*) echo "cmdify calc: invalid expression" >&2; return 1 ;;
        esac
        case "$result" in
            *.*) result="${result%"${result##*[!0]}"}"; result="${result%.}" ;;
        esac
        echo "${result:-0}"
    else
        result="$(( ${expr//^/**} ))" 2>/dev/null || {
            echo "cmdify calc: invalid expression. install the bc for decimals: <sudo apt install bc>" >&2
            return 1
        }
        echo "$result"
    fi
}
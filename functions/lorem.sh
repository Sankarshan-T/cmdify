# lorem: print placeholder text lol
lorem() {
    local n="${1:-1}" i
    case "$n" in
        ''|*[!0-9]*|0)
            echo "usage: lorem [paragraphs]" >&2
            return 1
        ;;
    esac
    
    local text="Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum."
    
    for ((i = 0; i < n; i++)); do
        echo "$text"
        [ "$i" -lt $((n - 1)) ] && echo
    done
}
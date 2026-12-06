# joke: print a random joke from the internet

joke() {
    local json
    json="$(curl -fsS --max-time 8 \
        -H 'Accept: application/json' \
        'https://icanhazdadjoke.com/' 2>/dev/null)" || {
        echo "joke: could not fetch a joke (offline?) hehe" >&2
        return 1
    }
    
    if command -v jq >/dev/null 2>&1; then
        printf '%s' "$json" | jq -r '.joke'
        elif command -v python3 >/dev/null 2>&1; then
        printf '%s' "$json" | python3 -c 'import json,sys; print(json.load(sys.stdin)["joke"])'
    else
        echo "cmdify joke: needs jq or python3 to read the result" >&2
        return 1
    fi
}
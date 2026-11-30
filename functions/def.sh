# def: look up the definition of a word

def() {
    if [ $# -ne 1 ]; then
        echo "usage: def <word>" >&2
        return 1
    fi
    
    local word="$1" json
    json="$(curl -fsS --max-time 8 \
        "https://api.dictionaryapi.dev/api/v2/entries/en/${word}" 2>/dev/null)" || {
        echo "def: no definition found for '$word' (or youre offline)" >&2
        return 1
    }
    
    if command -v jq >/dev/null 2>&1; then
        printf '%s' "$json" | jq -r '
            .[0] as $e
            | "\($e.word)" + (if $e.phonetic then "  \($e.phonetic)" else "" end),
              ($e.meanings[] |
                "",
                "  (\(.partOfSpeech))",
                (.definitions[:3] | to_entries[] |
        "  \(.key + 1). \(.value.definition)"))'
        elif command -v python3 >/dev/null 2>&1; then
        printf '%s' "$json" | python3 -c '
import json, sys
e = json.load(sys.stdin)[0]
print(e["word"] + ("  " + e["phonetic"] if e.get("phonetic") else ""))
for m in e["meanings"]:
    print("\n  (" + m["partOfSpeech"] + ")")
    for i, d in enumerate(m["definitions"][:3], 1):
        print("  %d. %s" % (i, d["definition"]))
        '
    else
        echo "def: needs jq or python3 to read the result" >&2
        return 1
    fi
}

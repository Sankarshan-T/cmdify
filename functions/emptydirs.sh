# emptydirs: list empty directories under the current directory

emptydirs() {
    local out
    out="$(find . -mindepth 1 -type d -empty 2>/dev/null | sort)"
    if [ -z "$out" ]; then
        echo "No empty directories found."
        return 0
    fi
    echo "Empty directories:"
    printf '%s\n' "$out"
}
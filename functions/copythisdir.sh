# copythisdir: copy the current directory path to the clipboard

copythisdir() {
    local dir="$PWD"

    if [ -n "${WAYLAND_DISPLAY:-}" ] && command -v wl-copy >/dev/null 2>&1; then
        printf '%s' "$dir" | wl-copy
    elif command -v xclip >/dev/null 2>&1; then
        printf '%s' "$dir" | xclip -selection clipboard
    elif command -v xsel >/dev/null 2>&1; then
        printf '%s' "$dir" | xsel --clipboard --input
    else
        echo "copythisdir: no clipboard tool found of your system." >&2
        echo "  for X11:     sudo apt install xclip" >&2
        echo "  for Wayland: sudo apt install wl-clipboard" >&2
        return 1
    fi

    echo "Copied to clipboard! : $dir"
}
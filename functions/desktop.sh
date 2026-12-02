# desktop: go to your desktop folder

desktop() {
    local dir="$HOME/Desktop"
    if [ ! -d "$dir" ]; then
        echo "cmdify: desktop - $dir does not exist" >&2
        return 1
    fi
    cd -- "$dir"
}

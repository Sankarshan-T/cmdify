# downloads: go to your downloads folder

downloads() {
    local dir="$HOME/Downloads"
    if [ ! -d "$dir" ]; then
        echo "cmdify: downloads - $dir does not exist" >&2
        return 1
    fi
    cd -- "$dir"
}

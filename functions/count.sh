# count: show the number of files and folders in the current directory

count() {
    local f files=0 dirs=0
    for f in ./* ./.[!.]* ./..?*; do
        [ -e "$f" ] || [ -L "$f" ] || continue
        if [ -d "$f" ] && [ ! -L "$f" ]; then
            dirs=$((dirs + 1))
        else
            files=$((files + 1))
        fi
    done
    echo "files: $files ~ Folders: $dirs ~ Total: $((files + dirs))"
}
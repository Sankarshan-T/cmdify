# lf: list only files in the current directory add -a to include hidden ones too

lf() {
    local all=0 f items=()
    [ "${1:-}" = "-a" ] && all=1
    
    for f in ./*; do
        [ -f "$f" ] && items+=("${f#./}")
    done
    if [ "$all" -eq 1 ]; then
        for f in ./.[!.]* ./..?*; do
            [ -f "$f" ] && items+=("${f#./}")
        done
    fi
    
    if [ ${#items[@]} -eq 0 ]; then
        echo "No files here."
        return 0
    fi
    printf '%s\n' "${items[@]}"
}

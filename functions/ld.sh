# ld: list only directories in the current directory add -a to include hidden ones too

ld() {
    local all=0 f items=()
    [ "${1:-}" = "-a" ] && all=1
    
    for f in ./*/; do
        [ -d "$f" ] && items+=("${f#./}")
    done
    
    if [ "$all" -eq 1 ]; then
        for f in ./.[!.]*/ ./..?*/; do
            [ -d "$f" ] && items+=("${f#./}")
        done
    fi
    
    if [ ${#items[@]} -eq 0 ]; then
        echo "no directories found in this place...."
        return 0
    fi
    printf '%s\n' "${items[@]}"
    
}

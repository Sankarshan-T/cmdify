# color: print a truecolor gradient for fun!

color() {
    local w="${COLUMNS:-64}" x r g b row line=""
    
    for ((x = 0; x < w; x++)); do
        r=$((255 - x * 255 / (w - 1)))
        g=$((x * 510 / (w - 1)))
        [ "$g" -gt 255 ] && g=$((510 - g))
        b=$((x * 255 / (w - 1)))
        line+="$(printf '\e[48;2;%d;%d;%dm \e[0m' "$r" "$g" "$b")"
    done
    
    for row in 1 2 3; do
        printf '%s\n' "$line"
    done
}
# flipacoin: flip a coin (optionally flip it N times)

flipacoin() {
    local n="${1:-1}" i heads=0 tails=0 result
    
    case "$n" in
        ''|*[!0-9]*|0)
            echo "usage: flipacoin [times]" >&2
            return 1
        ;;
    esac
    
    if [ "$n" -eq 1 ]; then
        if [ $((RANDOM % 2)) -eq 0 ]; then echo "Heads"; else echo "Tails"; fi
        return 0
    fi
    
    for ((i = 0; i < n; i++)); do
        if [ $((RANDOM % 2)) -eq 0 ]; then heads=$((heads + 1)); else tails=$((tails + 1)); fi
    done
    echo "cmdify flipped a coin $n times: heads $heads ~ tails $tails"
    
}
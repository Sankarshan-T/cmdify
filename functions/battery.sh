# battery: show battery charge level and status for laptops

battery() {
    local bat found=0 name cap status
    for bat in /sys/class/power_supply/BAT*; do
        [ -d "$bat" ] || continue
        found=1
        name="$(basename -- "$bat")"
        cap="$(cat "$bat/capacity" 2>/dev/null)"
        status="$(cat "$bat/status" 2>/dev/null)"
        
        printf '%s: %s%% (%s)\n' "$name" "${cap:-?}" "${status:-unknown}"
    done
    
    if [ "$found" -eq 0  ]; then
        echo "cmdify batter: no battery found is this a desktop PC?" >&2
        return 1
    fi
}


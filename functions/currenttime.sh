# currenttime: show the current time and timezone of the system

currenttime() {
    local tz_name
    tz_name="$(timedatectl show -p Timezone --value 2>/dev/null)"
    [ -z "$tz_name" ] && tz_name="$(cat /etc/timezone 2>/dev/null)"
    
    echo "Current time: $(date '+%A, %d %B %Y, %H:%M:%S')"
    echo "Timezone:     ${tz_name:-unknown} ($(date '+%Z, UTC%:z'))"
}
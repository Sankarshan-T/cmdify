# weather: show current weather (optionally for a city)

weather() {
    local city="${*:-}"
    city="${city// /+}"
    curl -fsS --max-time 8 "https://wttr.in/${city}?format=3" 2>/dev/null \
    || { echo "cmdify: could not fetch weather for this place (r u offline?)" >&2; return 1; }
}
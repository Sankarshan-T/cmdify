# speedtest: quick download and latency test

speedtest() {
    local url="${CMDIFY_SPEEDTEST_URL:-https://speed.cloudflare.com/__down?bytes=25000000}"
    local out speed ttfb total bytes mbps

    echo "Testing download speed (about 25 MB)..."
    out="$(curl -fsS --max-time 60 -o /dev/null \
        -w '%{speed_download} %{time_starttransfer} %{time_total} %{size_download}' \
        "$url" 2>/dev/null)" || {
        echo "speedtest: test failed (offline or server unreachable)" >&2
        return 1
    }

    read -r speed ttfb total bytes <<< "$out"
    mbps="$(awk -v s="$speed" 'BEGIN { printf "%.2f", s * 8 / 1000000 }')"

    echo "Download: $mbps Mbit/s"
    echo "Latency:  $(awk -v t="$ttfb" 'BEGIN { printf "%.0f", t * 1000 }') ms (time to first byte)"
    echo "Data:     $(awk -v b="$bytes" 'BEGIN { printf "%.1f", b / 1048576 }') MB in $(awk -v t="$total" 'BEGIN { printf "%.1f", t }') s"
}
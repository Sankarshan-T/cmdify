# cpu: show current CPU usage (measured over one second)

cpu() {
    local a b idle1 total1 idle2 total2 d_idle d_total
    read -r _ a b c idle1 d e f g _ < /proc/stat
    total1=$((a + b + c + idle1 + d + e + f + g))
    sleep 1
    read -r _ a b c idle2 d e f g _ < /proc/stat
    total2=$((a + b + c + idle2 + d + e + f + g))
    
    d_idle=$((idle2 + 0 - idle1))
    d_total=$((total2 - total1))
    [ "$d_total" -le 0 ] && d_total=1
    
    echo "CPU:  $(( (100 * (d_total - d_idle)) / d_total ))% used across $(nproc) cores"
    echo "Load: $(cut -d' ' -f1-3 /proc/loadavg) (1, 5, 15 min)"
}
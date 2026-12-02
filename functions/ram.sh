# ram: show current ram usage

ram() {
    free -m | awk '
        /^Mem:/  { printf "RAM:  %d MB used / %d MB total (%.1f%%), %d MB available\n", $3, $2, $3*100/$2, $7 }
    /^Swap:/ { if ($2 > 0) printf "Swap: %d MB used / %d MB total\n", $3, $2 }'
}
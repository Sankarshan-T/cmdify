# myip: show your public ip address

myip() {
    local url ip
    for url in https://icanhazip.com https://api.ipify.org https://ifconfig.me/ip; do
        ip="$(curl -fsS --max-time 5 "$url" 2>/dev/null)" && [ -n "$ip" ] && {
            echo "cmdify: Your public IP address"
            echo "$ip"
            return 0
        }
    done
    echo "myip: could not reach any lookup service (are you offline?)" >&2
    return 1
}
# localip: show your local (LAN) IP address
localip() {
    local ip
    ip="$(ip -4 route get 1.1.1.1 2>/dev/null | awk '{for(i=1;i<=NF;i++) if($i=="src") print $(i+1)}')"
    if [ -n "$ip" ]; then
        echo "cmdify: Your local IP address"
        echo "$ip"
    else
        echo "localip: no active network connection found, please connect to a network" >&2
        return 1
    fi
}
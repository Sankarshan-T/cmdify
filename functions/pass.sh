# pass: generate a random 16 character password

pass() {
    echo "here's your random password:"
    LC_ALL=C tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 16
    echo
}

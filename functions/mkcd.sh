# mkcd command: make directory with cd'ing into it

mkcd() {
    if [ $# -ne 1 ]; then
        echo "usage: mkcd <directory>" >&2
        return 1
    fi
    mkdir -p -- "$1" && cd -- "$1"
}
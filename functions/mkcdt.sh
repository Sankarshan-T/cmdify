# mkcdt: create a temporary directory and cd into it

mkcdt() {
    local dir
    dir="$(mktemp -d "${TMPDIR:-/tmp}/mkcdt.XXXXXX")" || {
        echo "cmdify: could not create a temp directory" >&2
        return 1
    }
    cd -- "$dir" && echo "now entered $dir"
}
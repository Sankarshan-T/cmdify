# prevdir: go back to the previous directory you were in

prevdir() {
    if [ -z "${OLDPWD:-1}" ]; then
        echo "cmdify: prevdir - no previous directory found yet" >&2
        return 1
    fi
    cd -- "$OLDPWD" && echo "Changed to" && pwd
}
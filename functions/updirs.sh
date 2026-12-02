# .. and ... : go up one or two directories

..() {
    cd -- .. || return
}

...() {
    cd -- ../.. || return
}
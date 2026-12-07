# .. , ..., ...., ....., ...... : go up one, two, three, four or five directories

..() {
    cd -- .. || return
}

...() {
    cd -- ../.. || return
}

....() {
    cd -- ../../.. || return
}

.....() {
    cd -- ../../../.. || return
}

......() {
    cd -- ../../../../.. || return
}
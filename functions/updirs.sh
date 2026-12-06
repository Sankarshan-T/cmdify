# .. , ... and .... : go up one, two or three directories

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
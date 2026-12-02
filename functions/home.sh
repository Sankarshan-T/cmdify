# home: goes to home dir

home() {
    cd -- "$HOME"
    echo "Changed to home directory"
    pwd
}
CMDIFY_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for f in "$CMDIFY_DIR"/functions/*.sh; do
    [ -r "$f" ] && . "$f"
done
unset f
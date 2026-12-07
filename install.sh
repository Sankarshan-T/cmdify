#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RC="$HOME/.bashrc"

touch "$RC"

if grep -qF "# >>> cmdify >>>" "$RC"; then
    echo "cmdify is already installed. run ./uninstall.sh first to change the path."
    exit 0
fi

[ -e "$RC.cmdify-backup" ] || cp -- "$RC" "$RC.cmdify-backup"

cat >> "$RC" <<EOF


# >>> cmdify >>>
[ -r "$DIR/cmdify.sh" ] && . "$DIR/cmdify.sh"
# <<< cmdify <<<
EOF

echo "Cmdify Installed! Run: source ~/.bashrc"
echo "Backup of your original .bashrc: $RC.cmdify-backup"
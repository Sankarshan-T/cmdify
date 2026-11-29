#!/usr/bin/env bash
set -euo pipefail
sed -i '/# >>> cmdify >>>/,/# <<< cmdify <<</d' "$HOME/.bashrc"
echo "Cmdify removed from ~/.bashrc!"
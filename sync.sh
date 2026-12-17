#!/usr/bin/env bash
# Copia as configs atuais da sua home PARA o repositorio (use depois de mudar algo).
# Depois: git add -A && git commit -m "..." && git push
set -euo pipefail
cd "$(dirname "$0")"
grep -v '^#' files.txt | while read -r f; do
  [ -n "$f" ] || continue
  [ -e "$HOME/$f" ] && install -D -m "$(stat -c %a "$HOME/$f")" "$HOME/$f" "$f"
done
sed -i "s|$HOME/|~/|g" .config/hypr/hyprpaper.conf
git status --short

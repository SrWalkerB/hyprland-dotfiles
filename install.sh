#!/usr/bin/env bash
# Instala este setup do Hyprland numa maquina Arch.
# Faz backup de qualquer arquivo que ja exista antes de substituir.
set -euo pipefail
cd "$(dirname "$0")"

if [ "${1:-}" != "--no-packages" ]; then
  echo ">> Instalando pacotes (pede sudo)..."
  sudo pacman -S --needed $(grep -v '^#' packages.txt | xargs)
fi

backup="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
echo ">> Copiando arquivos (backup dos antigos em $backup)"
grep -v '^#' files.txt | while read -r f; do
  [ -n "$f" ] || continue
  if [ -e "$HOME/$f" ]; then
    mkdir -p "$backup/$(dirname "$f")"
    cp -a "$HOME/$f" "$backup/$f"
  fi
  install -D -m "$(stat -c %a "$f")" "$f" "$HOME/$f"
done

# hyprpaper nao entende "~": troca pelo caminho real da home
sed -i "s|~/|$HOME/|g" "$HOME/.config/hypr/hyprpaper.conf"

echo ">> Papeis de parede padrao do Hyprland em ~/Pictures/Wallpapers"
mkdir -p "$HOME/Pictures/Wallpapers" "$HOME/Pictures/Screenshots"
cp -n /usr/share/hypr/wall*.png "$HOME/Pictures/Wallpapers/" 2>/dev/null || true

echo ">> Tema escuro para apps GTK"
gsettings set org.gnome.desktop.interface color-scheme prefer-dark 2>/dev/null || true
gsettings set org.gnome.desktop.interface icon-theme breeze-dark 2>/dev/null || true

echo ">> Servicos"
sudo systemctl enable --now bluetooth 2>/dev/null || true

echo
echo "Pronto! Saia e entre de novo no Hyprland (SUPER+M) para carregar tudo."
echo "Depois aperte SUPER+K para ver os atalhos."

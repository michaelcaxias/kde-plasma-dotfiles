#!/usr/bin/env bash
# Copia os arquivos de configuracao atuais do KDE Plasma para configs/
# Rode isso sempre que quiser atualizar o repositorio com o estado atual do sistema.

set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$DIR/configs"
mkdir -p "$DEST"

FILES=(
  kdeglobals
  kwinrc
  plasmarc
  kcminputrc
  plasma-org.kde.plasma.desktop-appletsrc
  kglobalshortcutsrc
  kcmfonts
)

for f in "${FILES[@]}"; do
  src="$HOME/.config/$f"
  if [ -f "$src" ]; then
    cp "$src" "$DEST/$f"
    echo "copiado: $f"
  else
    echo "aviso: $f nao encontrado, pulando"
  fi
done

# zsh
ZDEST="$DIR/zsh"
mkdir -p "$ZDEST"
if [ -f "$HOME/.zshrc" ]; then
  cp "$HOME/.zshrc" "$ZDEST/.zshrc"
  echo "copiado: .zshrc"
fi

echo "Backup concluido."

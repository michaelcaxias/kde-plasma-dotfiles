#!/usr/bin/env bash
# Aplica as configuracoes do KDE Plasma salvas neste repositorio na maquina atual.
# ATENCAO: isso sobrescreve seus arquivos de config atuais em ~/.config.
# Um backup do estado anterior e feito automaticamente em ~/.config/kde-dotfiles-backup-<data>/

set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$DIR/configs"

if [ ! -d "$SRC" ]; then
  echo "Diretorio configs/ nao encontrado. Rode backup.sh em uma maquina configurada primeiro."
  exit 1
fi

read -rp "Isso vai sobrescrever suas configs atuais do Plasma. Continuar? [y/N] " ans
if [[ "$ans" != "y" && "$ans" != "Y" ]]; then
  echo "Cancelado."
  exit 0
fi

BACKUP_DIR="$HOME/.config/kde-dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"

for f in "$SRC"/*; do
  name="$(basename "$f")"
  target="$HOME/.config/$name"
  if [ -f "$target" ]; then
    cp "$target" "$BACKUP_DIR/$name"
  fi
  cp "$f" "$target"
  echo "restaurado: $name"
done

echo "Backup das configs anteriores salvo em: $BACKUP_DIR"

# zsh
ZSRC="$DIR/zsh/.zshrc"
if [ -f "$ZSRC" ]; then
  if [ -f "$HOME/.zshrc" ]; then
    cp "$HOME/.zshrc" "$BACKUP_DIR/.zshrc"
  fi
  cp "$ZSRC" "$HOME/.zshrc"
  echo "restaurado: .zshrc"
fi

echo ""
echo "Reiniciando plasmashell e kwin para aplicar as mudancas..."

if command -v kwin_wayland >/dev/null 2>&1 || command -v kwin_x11 >/dev/null 2>&1; then
  qdbus org.kde.KWin /KWin reconfigure 2>/dev/null || true
fi

if command -v plasmashell >/dev/null 2>&1; then
  kquitapp6 plasmashell 2>/dev/null || kquitapp5 plasmashell 2>/dev/null || true
  (plasmashell >/dev/null 2>&1 &)
fi

echo ""
echo "Concluido. Se algo nao aplicar corretamente, faca logout/login."
echo ""
echo "Lembrete: pacotes/extensoes precisam estar instalados separadamente:"
echo "  - Tema Layan (Look and Feel + Aurorae + Plasma theme): com.github.vinceliuice.Layan"
echo "  - Icones: Colloid"
echo "  - Cursor: Bibata-Modern-Ice"
echo "  - Widgets: TahoeLauncher, luisbocanegra.panel.colorizer, luisbocanegra.panelspacer.extended,"
echo "             org.latgardi.darwinmenu, org.kde.windowtitle.Fork"
echo "  - Wallpaper Engine: com.github.catsout.wallpaperEngineKde (plasmusic/wallpaperEngineKde plugin)"
echo "  Veja install-widgets.sh para instalar via kpackagetool6 (quando disponivel)."

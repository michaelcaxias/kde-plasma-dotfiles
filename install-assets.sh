#!/usr/bin/env bash
# Baixa e instala os temas/icones/cursor de terceiros usados neste setup.
# Estes NAO ficam versionados no repo (sao grandes e tem licenca/repositorio proprio),
# entao este script clona e roda o instalador oficial de cada projeto.
#
# Revise os links antes de rodar caso algum projeto tenha mudado de lugar.

set -euo pipefail

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

echo "=== Tema Layan (Plasma theme + Aurorae + Look-and-feel + esquema de cores) ==="
git clone --depth=1 https://github.com/vinceliuice/Layan-kde.git "$WORK/Layan-kde"
(cd "$WORK/Layan-kde" && ./install.sh)

echo ""
echo "=== Icones Colloid ==="
git clone --depth=1 https://github.com/vinceliuice/Colloid-icon-theme.git "$WORK/Colloid-icon-theme"
(cd "$WORK/Colloid-icon-theme" && ./install.sh -t default)

echo ""
echo "=== Cursor Bibata-Modern-Ice ==="
git clone --depth=1 https://github.com/ful1e5/Bibata_Cursor.git "$WORK/Bibata_Cursor"
mkdir -p ~/.icons
if [ -d "$WORK/Bibata_Cursor/themes/Bibata-Modern-Ice" ]; then
  cp -r "$WORK/Bibata_Cursor/themes/Bibata-Modern-Ice" ~/.icons/
else
  echo "Diretorio do tema nao encontrado no clone; baixe manualmente em:"
  echo "https://github.com/ful1e5/Bibata_Cursor/releases (arquivo Bibata-Modern-Ice)"
fi

echo ""
echo "=== Plugin Wallpaper Engine para Plasma ==="
git clone --depth=1 --recursive https://github.com/catsout/wallpaper-engine-kde-plugin.git "$WORK/wallpaper-engine-kde-plugin"
echo "Siga as instrucoes de build/instalacao em:"
echo "$WORK/wallpaper-engine-kde-plugin (dependencias de build variam por distro)"
echo "Doc oficial: https://github.com/catsout/wallpaper-engine-kde-plugin#build"

echo ""
echo "=== Concluido (verifique cada secao acima por erros) ==="
echo "Depois rode: install.sh (configs) e install-widgets.sh (widgets)"

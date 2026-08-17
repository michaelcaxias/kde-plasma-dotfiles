#!/usr/bin/env bash
# Instala os plasmoids (widgets) customizados que estao versionados em plasmoids/
# Esses sao os widgets pequenos que fazem parte do visual (macOS-like) e nao tem
# um "installer" oficial de terceiros, entao ficam versionados diretamente aqui.

set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$DIR/plasmoids"

if ! command -v kpackagetool6 >/dev/null 2>&1; then
  echo "kpackagetool6 nao encontrado. Instale o pacote kpackagetool do KDE (kf6) primeiro."
  exit 1
fi

for plasmoid in "$SRC"/*/; do
  name="$(basename "$plasmoid")"
  echo "Instalando widget: $name"
  kpackagetool6 --type Plasma/Applet --install "$plasmoid" 2>/dev/null \
    || kpackagetool6 --type Plasma/Applet --upgrade "$plasmoid"
done

echo ""
echo "Widgets instalados. Adicione-os aos paineis manualmente (ou restaure"
echo "plasma-org.kde.plasma.desktop-appletsrc via install.sh, que ja referencia eles)."

# kde-plasma-dotfiles

Backup e automacao das minhas configuracoes de tema/widgets do KDE Plasma
(visual estilo macOS: tema Layan, dock/menu global, wallpaper animado).

## Visual atual

- **Look and Feel**: Layan (`com.github.vinceliuice.Layan`)
- **Tema Plasma / Aurorae (decoracao de janela) / esquema de cores**: Layan
- **Icones**: Colloid
- **Cursor**: Bibata-Modern-Ice
- **Fonte**: Inter, 10pt
- **Efeitos ativos**: Blur, Contrast, Translucency
- **Wallpaper**: Wallpaper Engine (plugin `com.github.catsout.wallpaperEngineKde`)

### Paineis

- **Painel inferior**: TahoeLauncher (dock estilo macOS) + barra de tarefas com icones + colorizer
- **Painel superior**: menu estilo Darwin (`darwinmenu`) + titulo da janela ativa + menu global do app +
  relogio + mostrar area de trabalho + system tray completa (rede, volume, bateria, bluetooth, clima, etc)

Detalhes completos: veja os arquivos em `configs/`.

## Estrutura do repo

```
configs/            # dotfiles do KDE (kwinrc, kdeglobals, plasmarc, etc)
plasmoids/          # widgets customizados (codigo fonte, versionado direto)
zsh/                # .zshrc (assume Oh My Zsh ja instalado)
backup.sh           # copia as configs atuais do sistema para configs/
install.sh          # aplica configs/ no sistema atual (sobrescreve ~/.config)
install-widgets.sh  # instala os widgets de plasmoids/ via kpackagetool6
install-assets.sh   # baixa e instala temas/icones/cursor de terceiros (Layan, Colloid, Bibata, Wallpaper Engine)
```

## Uso

### Numa maquina ja configurada (atualizar o repo)

```bash
./backup.sh
git add -A && git commit -m "update configs"
```

### Numa maquina nova (aplicar tudo)

```bash
./install-assets.sh    # instala temas/icones/cursor de terceiros
./install-widgets.sh   # instala os widgets customizados
./install.sh           # aplica as configs (paineis, efeitos, tema selecionado)
```

Pode ser necessario logout/login para tudo aplicar corretamente.

## Observacoes

- `install.sh` sobrescreve arquivos em `~/.config`, mas faz backup automatico do
  estado anterior em `~/.config/kde-dotfiles-backup-<data>/`.
- `plasma-org.kde.plasma.desktop-appletsrc` referencia paineis por IDs internos do Plasma;
  em uma instalacao completamente nova isso normalmente funciona bem, mas se voce ja
  tiver paineis customizados na maquina de destino pode haver conflito/duplicacao.
- Os widgets de terceiros (TahoeLauncher, darwinmenu, windowtitle Fork, luisbocanegra.*)
  nao tinham uma fonte oficial confirmada, entao o codigo instalado localmente foi
  copiado para `plasmoids/` como backup.
- `zsh/.zshrc` assume que o [Oh My Zsh](https://ohmyz.sh/) ja esta instalado
  (`sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"`)
  antes de restaurar o arquivo.

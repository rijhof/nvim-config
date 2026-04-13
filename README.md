# Neovim Configuration

Konfiguration für WordPress/Bedrock/Timber/Twig-Entwicklung.

## Installation

### 1. Abhängigkeiten installieren

```bash
# LSP Server
npm install -g intelephense                    # PHP
npm install -g typescript typescript-language-server  # JS/TS
npm install -g vscode-langservers-extracted    # CSS/SCSS/HTML

# Optionale Tools
brew install ripgrep                           # Schnelle Suche für fzf
brew install fzf                               # Fuzzy Finder
```

### 2. Neovim starten & Plugins installieren

```bash
nvim
```

Beim ersten Start installiert vim-plug sich automatisch. Dann:

```vim
:PlugInstall
```

Nach der Installation Neovim neu starten.

## Tastenkürzel

### Leader Key: `<Space>`

### Dateinavigation

| Kürzel | Aktion |
|--------|--------|
| `<Space>e` | NERDTree öffnen/schließen |
| `<Space>f` | Dateien suchen (FZF) |
| `<Space>g` | Text in Dateien suchen (Ripgrep) |
| `<Space>b` | Offene Buffer anzeigen |
| `<Space>h` | Zuletzt geöffnete Dateien |
| `<Space>w` | Speichern |

### Linting & Formatting (ALE)

| Kürzel | Aktion |
|--------|--------|
| `]d` | Zum nächsten Fehler |
| `[d` | Zum vorherigen Fehler |
| `<Space>af` | Datei manuell formatieren |

**Auto-Fix:** Dateien werden beim Speichern automatisch formatiert.

### PHP (Phpactor)

| Kürzel | Aktion |
|--------|--------|
| `<Space>u` | Klasse importieren (use statement) |
| `<Space>mm` | Kontextmenü öffnen |
| `<Space>nn` | Navigation |
| `gd` | Zur Definition springen |
| `gr` | Referenzen finden |
| `K` | Hover-Info anzeigen |

### Fenster-Navigation

| Kürzel | Aktion |
|--------|--------|
| `Ctrl+h` | Zum linken Fenster |
| `Ctrl+j` | Zum unteren Fenster |
| `Ctrl+k` | Zum oberen Fenster |
| `Ctrl+l` | Zum rechten Fenster |

### Autocomplete

| Kürzel | Aktion |
|--------|--------|
| `<Tab>` | Nächster Vorschlag |
| `<Shift+Tab>` | Vorheriger Vorschlag |
| `<Enter>` | Auswahl bestätigen |
| `Ctrl+Space` | Autocomplete öffnen |
| `Ctrl+e` | Autocomplete schließen |

### Sonstiges

| Kürzel | Aktion |
|--------|--------|
| `<Space><Space>` | Suchmarkierung entfernen |
| `gcc` | Zeile (un)kommentieren |
| `gc` + motion | Bereich (un)kommentieren |

## Unterstützte Dateitypen

| Typ | Syntax | LSP | Linting | Formatting |
|-----|--------|-----|---------|------------|
| PHP | ✓ | Intelephense | phpcs, phpstan | php-cs-fixer, pint |
| Twig | ✓ | - | - | prettier |
| SCSS | ✓ | cssls | stylelint | prettier, stylelint |
| JavaScript | ✓ | tsserver | eslint | prettier, eslint |

## Plugin-Verwaltung

```vim
:PlugInstall    " Plugins installieren
:PlugUpdate     " Plugins aktualisieren
:PlugClean      " Ungenutzte Plugins entfernen
:PlugStatus     " Plugin-Status anzeigen
```

## Troubleshooting

### LSP funktioniert nicht

```vim
:LspInfo        " LSP-Status prüfen
:checkhealth    " Neovim-Health-Check
```

### ALE-Fehler prüfen

```vim
:ALEInfo        " ALE-Konfiguration und gefundene Linter
```

### Intelephense Stubs fehlen

Falls WordPress-Funktionen nicht erkannt werden, installiere zusätzliche Stubs:

```bash
cd ~/.local/share/nvim/plugged/phpactor
composer require --dev php-stubs/wordpress-stubs php-stubs/acf-pro-stubs
```

## Projektspezifische Einstellungen

Die Konfiguration respektiert `.editorconfig` im Projekt automatisch.

Für projekt-spezifische Einstellungen kannst du eine `.nvim.lua` oder `.nvimrc` im Projektordner anlegen (erfordert `set exrc` in init.vim).

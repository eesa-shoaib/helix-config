# helix-config

My personal [Helix](https://helix-editor.com/) configuration: editor settings,
language server setup, custom themes, and formatters.

## Structure

```
.
├── config.toml        # Editor configuration
├── languages.toml     # Language servers, formatters, and indentation
├── formatters/        # Custom formatter wrapper and config (odinfmt)
├── themes/            # Custom themes (es-*.toml) and screenshots
└── install.sh         # Installs this config into ~/.config/helix
```

## Installation

Clone the repo and run the install script:

```sh
git clone git@github.com:eesa-shoaib/helix-config.git
cd helix-config
./install.sh
```

The script copies `config.toml`, `languages.toml`, `themes/`, and `formatters/`
into `${XDG_CONFIG_HOME:-$HOME/.config}/helix` and fixes up the formatter path
for that location. You can also pass a different target directory:

```sh
./install.sh /path/to/helix-config-dir
```

It also checks for the external tools referenced by `languages.toml` (Helix,
language servers, `clang-format`, `odinfmt`) and reports anything missing.

## Themes

### `es-miasma.toml`

![es-miasma](themes/screenshots/es-miasma.png)

### `es-miasma-slate.toml`

![es-miasma-slate](themes/screenshots/es-miasma-slate.png)

### `es-dragonglass.toml`

![es-dragonglass](themes/screenshots/es-dragonglass.png)

### `es-dragonstone.toml`

![es-dragonstone](themes/screenshots/es-dragonstone.png)

### `es-miasmi-claude.toml`

![es-miasmi-claude](themes/screenshots/es-miasmi-claude.png)

### `es-gilded-charcoal.toml`

![es-gilded-charcoal](themes/screenshots/es-gilded-charcoal.png)

### `es-cocytus.toml`

![es-cocytus](themes/screenshots/es-cocytus.png)

### `es-dark-like-wine.toml`

![es-dark-like-wine](themes/screenshots/es-dark-like-wine.png)

### `es-godswood.toml`

![es-godswood](themes/screenshots/es-godswood.png)

### `es-selva-oscura.toml`

![es-selva-oscura](themes/screenshots/es-selva-oscura.png)

## Tip

To display borders around Helix popups, menus, and info boxes, and colored
statusline mode badges, add these under `[editor]` in `config.toml`:

```toml
popup-border = "all"
color-modes = true
```

#!/usr/bin/env bash
# Install this Helix config into ~/.config/helix (or a given target directory).
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${1:-${XDG_CONFIG_HOME:-$HOME/.config}/helix}"

if [[ "$REPO_DIR" != "$TARGET" ]]; then
  mkdir -p "$TARGET/themes" "$TARGET/formatters"

  cp "$REPO_DIR/config.toml" "$TARGET/config.toml"
  cp "$REPO_DIR/languages.toml" "$TARGET/languages.toml"
  cp "$REPO_DIR"/themes/*.toml "$TARGET/themes/"
  cp "$REPO_DIR"/formatters/* "$TARGET/formatters/"

  # Point the odinfmt wrapper at this installation location.
  escaped_target="$(printf '%s' "$TARGET" | sed 's/[&|\\]/\\&/g')"
  sed -i "s|\"[^\"]*formatters/odinfmt\.sh\"|\"$escaped_target/formatters/odinfmt.sh\"|" \
    "$TARGET/languages.toml"
fi

chmod +x "$TARGET/formatters/odinfmt.sh"

echo "Installed Helix config to $TARGET"

missing=()
for cmd in helix clangd clang-format gopls vtsls vue-language-server \
  pyright-langserver tailwindcss-language-server ols odinfmt; do
  command -v "$cmd" >/dev/null 2>&1 || missing+=("$cmd")
done

if ((${#missing[@]} > 0)); then
  echo
  echo "Missing optional tools required by languages.toml:"
  printf '  - %s\n' "${missing[@]}"
  echo "Install the ones for the languages you use."
fi

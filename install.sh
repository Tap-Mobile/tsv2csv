#!/bin/sh
# Installs tsv2table into ~/.local/bin (or the folder given as the first argument).
set -e
dest="${1:-$HOME/.local/bin}"
mkdir -p "$dest"
cp "$(dirname "$0")/tsv2table" "$dest/tsv2table"
chmod +x "$dest/tsv2table"
echo "Installed $dest/tsv2table"
case ":$PATH:" in
  *":$dest:"*) ;;
  *) echo "Note: $dest is not on your PATH. Add it, e.g.: echo 'export PATH=\"$dest:\$PATH\"' >> ~/.zshrc" ;;
esac

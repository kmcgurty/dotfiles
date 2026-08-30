#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p ~/.local/share/fonts

cp "$SCRIPT_DIR"/FiraMonoNerdFont/*.otf ~/.local/share/fonts/
fc-cache -f

gsettings set org.gnome.desktop.interface monospace-font-name 'FiraMono Nerd Font 11'

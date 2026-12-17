#!/bin/bash

sudo apt update
sudo apt install -y build-essential curl fish

# Rust/Cargo setup
curl https://sh.rustup.rs -sSf | sh
source "$HOME/.cargo/env"

cargo install eza fnm

chsh -s "$(command -v fish)"

echo "Install complete. Relog to launch the fish shell."

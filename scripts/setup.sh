#!/bin/bash

sudo apt update
sudo apt install -y fish curl

# Rust/Cargo setup
curl https://sh.rustup.rs -sSf | sh
source "$HOME/.cargo/env"

cargo install eza fnm

exec fish

#!/usr/bin/env bash

# Fail on any command.
set -euxo pipefail

# Install ZSH
sudo apt install -y git-core zsh curl
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    RUNZSH=no CHSH=no KEEP_ZSHRC=yes \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

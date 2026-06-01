#!/usr/bin/env bash

# Fail on any command.
set -euxo pipefail

# Install Powerline for VIM.
sudo apt update
sudo apt install -y python3.12-venv fonts-powerline

mkdir -p ~/.venvs
if [ ! -d ~/.venvs/powerline ]; then
	python3 -m venv ~/.venvs/powerline
fi
~/.venvs/powerline/bin/pip install powerline-status

sudo cp configs/.vimrc ~/.vimrc

# Install Patched Font
mkdir -p ~/.fonts
sudo cp -a fonts/. ~/.fonts/

fc-cache -fv

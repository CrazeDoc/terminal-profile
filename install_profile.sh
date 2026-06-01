#!/usr/bin/env bash

# Fail on any command.
set -euxo pipefail

# Install plug-ins (you can git-pull to update them later).
if [ ! -d ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting ]; then
    git clone https://github.com/zsh-users/zsh-syntax-highlighting
fi

if [ ! -d ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting ]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions
fi

# Replace the configs with the saved one.
sudo cp configs/.zshrc ~/.zshrc

# Copy the modified Agnoster Theme
sudo cp configs/pixegami-agnoster.zsh-theme ~/.oh-my-zsh/themes/pixegami-agnoster.zsh-theme

# Color Theme
dconf load /org/gnome/terminal/legacy/profiles:/:fb358fc9-49ea-4252-ad34-1d25c649e633/ < configs/terminal_profile.dconf

# Add it to the default list in the terminal
add_list_id="fb358fc9-49ea-4252-ad34-1d25c649e633"

current_list=$(dconf read /org/gnome/terminal/legacy/profiles:/list)

if ! echo "$current_list" | grep -q "$add_list_id"; then
    new_list="${current_list%]} ,'$add_list_id']"
    dconf write /org/gnome/terminal/legacy/profiles:/list "$new_list"
fi

dconf write /org/gnome/terminal/legacy/profiles:/default "'$add_list_id'"

# Switch the shell.
chsh -s $(which zsh)

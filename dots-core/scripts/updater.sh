#!/usr/bin/env bash
set -e

sudo -v

while true; do
    sudo -n true
    sleep 60
    kill -0 "$$" || exit
done 2>/dev/null &

if [[ ! -f ~/.last_pacman_update || $(date +%Y-%m-%d) != $(cat ~/.last_pacman_update) ]]; then
    echo "Sprawdzanie aktualizacji systemu..."
    pacman -Syu --noconfirm
    yay -Syu
    if [[ $? -eq 0 ]]; then
        date +%Y-%m-%d > ~/.last_pacman_update
    fi
fi

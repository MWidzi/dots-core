if [[ ! -f ~/.last_pacman_update || $(date +%Y-%m-%d) != $(cat ~/.last_pacman_update) ]]; then
    echo "Sprawdzanie aktualizacji systemu..."
    sudo pacman -Syu
    if [[ $? -eq 0 ]]; then
        date +%Y-%m-%d > ~/.last_pacman_update
    fi
fi

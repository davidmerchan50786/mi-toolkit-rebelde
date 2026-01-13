#!/bin/bash
# Borro lo que el sistema acumula... como el capitalismo acumula deudas.
limpiar_todo() {
    echo "Voy a limpiar la basura del sistema. Respira tranquilo."
    sudo apt clean 2>/dev/null && sudo apt autoclean 2>/dev/null
    sudo snap remove --purge $(snap list --all | awk '/disabled/{print $1 "-" $2}') 2>/dev/null
    flatpak uninstall --unused 2>/dev/null
    echo "Listo. Menos ruido, mas libertad."
}
limpiar_todo

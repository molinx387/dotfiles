#!/bin/bash

# --- Configuración ---
dir="$HOME/Pictures/Screenshots"
file="Screenshot_$(date +%Y%m%d_%H%M%S).png"

# Asegurar que el directorio existe
mkdir -p "$dir"

# Opciones del Menú
screen="  Pantalla Completa"
area="  Seleccionar Area"
window="  Ventana Activa"
in_five="  En 5 Segundos"

# Lanzar Rofi
selected_option=$(echo -e "$screen\n$area\n$window\n$in_five" | rofi -dmenu -i -p "Scrot HD" -theme ~/.config/rofi/themes/screenshot.rasi)

# Función para procesar la imagen
process_image() {
    if [ -f "$dir/$file" ]; then
        # Copiar al portapapeles
        xclip -selection clipboard -t image/png -i "$dir/$file"
        # Notificación
        notify-send -u normal -i "$dir/$file" "Captura HD" "Guardada y copiada al portapapeles."
    fi
}

# NOTA: Añadimos '-q 100' para máxima calidad
case $selected_option in
    $screen)
        sleep 0.5
        scrot -q 100 "$dir/$file"
        process_image
        ;;
    $area)
        # -f congela la pantalla al seleccionar (ayuda a la precisión visual)
        scrot -q 100 -s -f "$dir/$file"
        process_image
        ;;
    $window)
        sleep 0.5
        scrot -q 100 -u "$dir/$file"
        process_image
        ;;
    $in_five)
        notify-send "Captura en 5s..." "Prepara tu pose."
        scrot -q 100 -d 5 "$dir/$file"
        process_image
        ;;
esac

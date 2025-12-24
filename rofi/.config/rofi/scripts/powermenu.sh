#!/bin/bash

# Opciones con iconos Nerd Fonts
shutdown="  Apagar"
reboot="  Reiniciar"
lock="  Bloquear"
suspend="  Suspender"
logout="  Cerrar Sesión"

# Enviamos las opciones a Rofi
# Usamos -p "Adiós" para el prompt
selected_option=$(echo -e "$lock\n$suspend\n$logout\n$reboot\n$shutdown" | rofi -dmenu -i -p " Skull & Fire" -theme ~/.config/rofi/themes/powermenu.rasi)

# Ejecutamos el comando según la opción elegida
case $selected_option in
    $shutdown)
        systemctl poweroff
        ;;
    $reboot)
        systemctl reboot
        ;;
    $lock)
        # Usamos i3lock como tienes en tu config
        ~/.config/i3/lock.sh
        ;;
    $suspend)
        systemctl suspend
        ;;
    $logout)
        i3-msg exit
        ;;
esac

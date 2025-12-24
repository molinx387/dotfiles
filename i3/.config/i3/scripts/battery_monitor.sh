#!/bin/bash

# Flags para recordar si ya avisamos (evita spam de notificaciones)
flag_20=0
flag_15=0
flag_5=0

while true; do
    # Obtenemos el porcentaje de batería y el estado (Cargando/Descargando)
    # Usamos acpi como en tu i3blocks
    battery_level=$(acpi -b | grep -P -o '[0-9]+(?=%)' | head -n1)
    charging=$(acpi -b | grep "Charging")

    # SI ESTÁ CARGANDO: Reseteamos los avisos para la próxima vez
    if [ ! -z "$charging" ]; then
        flag_20=0
        flag_15=0
        flag_5=0
    else
        # SI ESTÁ DESCARGANDO: Comprobamos los niveles
        
        # Nivel CRÍTICO (5%)
        if [ "$battery_level" -le 5 ] && [ "$flag_5" -eq 0 ]; then
            notify-send -u critical "BATERÍA CRÍTICA ($battery_level%)" "El equipo se apagará pronto. Conecta el cargador YA."
            flag_5=1
            flag_15=1
            flag_20=1
        
        # Nivel BAJO (15%)
        elif [ "$battery_level" -le 15 ] && [ "$flag_15" -eq 0 ]; then
            notify-send -u critical "Batería Baja ($battery_level%)" "Queda poca carga. Busca tu cargador."
            flag_15=1
            flag_20=1
            
        # Nivel ADVERTENCIA (20%)
        elif [ "$battery_level" -le 20 ] && [ "$flag_20" -eq 0 ]; then
            notify-send -u normal "Batería al $battery_level%" "Considera conectar el cargador."
            flag_20=1
        fi
    fi

    # Revisar de nuevo en 60 segundos
    sleep 60
done

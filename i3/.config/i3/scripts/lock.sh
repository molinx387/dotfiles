#!/bin/bash

# --- PALETA SKULL & FIRE ---
# Transparencia (80 hex = 50% aprox)
ALPHA='80'
# Fondo: Oscuro (Void)
BG="#1a1b26"
# Naranja Fuego (Anillo por defecto)
ORANGE="#ff9e64"
# Azul Cráneo (Verificando / Teclas)
BLUE="#7aa2f7"
# Rojo Alerta (Error / Borrar)
RED="#ff5d4e"
# Blanco Hueso (Texto)
TEXT="#c0caf5"
# Transparente (Para líneas internas que no queremos ver)
TR="00000000"

# Tu Wallpaper
IMAGE="$HOME/.config/wallpaper/blur_my_wall.png"

# Comandos exclusivos de i3lock-color
# Ahora que lo compilaste, todo esto funcionará:
i3lock \
  --image="$IMAGE" \
  --centered \
  --clock \
  --time-str="%H:%M" \
  --date-str="%A, %d %B" \
  --radius=120 \
  --ring-width=12 \
  \
  --inside-color="$BG$ALPHA" \
  --ring-color="$ORANGE" \
  --line-color="$TR" \
  --separator-color="$ORANGE" \
  \
  --insidever-color="$BG$ALPHA" \
  --ringver-color="$BLUE" \
  \
  --insidewrong-color="$BG$ALPHA" \
  --ringwrong-color="$RED" \
  \
  --verif-color="$TEXT" \
  --wrong-color="$TEXT" \
  --time-color="$TEXT" \
  --date-color="$TEXT" \
  --layout-color="$TEXT" \
  --keyhl-color="$BLUE" \
  --bshl-color="$RED" \
  \
  --screen 1 \
  --indicator \
  --pass-media-keys \
  --pass-screen-keys \
  --pass-volume-keys

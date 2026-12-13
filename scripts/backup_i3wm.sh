#!/bin/bash

# Script para respaldar la configuración de i3wm

BACKUP_DIR="./configuracion/i3wm_backup"
I3_CONFIG_DIR="$HOME/.config/i3"

# Crear carpeta de respaldo
echo "Creando carpeta de respaldo: $BACKUP_DIR"
mkdir -p "$BACKUP_DIR"

# Copiar configuración de i3wm
if [ -d "$I3_CONFIG_DIR" ]; then
    echo "Copiando configuración de i3wm desde $I3_CONFIG_DIR a $BACKUP_DIR"
    cp -r "$I3_CONFIG_DIR" "$BACKUP_DIR"
else
    echo "Directorio de configuración de i3wm no encontrado en $HOME/.config"
fi

echo "Respaldo de i3wm completado en $BACKUP_DIR"

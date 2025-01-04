#!/bin/bash

# Script para respaldar la configuración de zsh y oh-my-zsh

BACKUP_DIR="./configuracion/zsh_backup"
ZSH_CONFIG="$HOME/.zshrc"
OH_MY_ZSH="$HOME/.oh-my-zsh"

# Crear carpeta de respaldo
echo "Creando carpeta de respaldo: $BACKUP_DIR"
mkdir -p "$BACKUP_DIR"

# Copiar configuración de zsh
if [ -f "$ZSH_CONFIG" ]; then
    echo "Copiando $ZSH_CONFIG a $BACKUP_DIR"
    cp "$ZSH_CONFIG" "$BACKUP_DIR"
else
    echo "Archivo .zshrc no encontrado en $HOME"
fi

# Copiar configuración de oh-my-zsh
if [ -d "$OH_MY_ZSH" ]; then
    echo "Copiando $OH_MY_ZSH a $BACKUP_DIR"
    cp -r "$OH_MY_ZSH" "$BACKUP_DIR"
else
    echo "Directorio .oh-my-zsh no encontrado en $HOME"
fi

echo "Respaldo de zsh completado en $BACKUP_DIR"


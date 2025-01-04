#!/bin/bash

# Salir en caso de error
set -e

# Variables para carpetas específicas
CACHE_DIRS=(
    "node_modules"
    ".cache"
)

# Función para imprimir mensajes con formato
function print_message() {
    echo -e "\n\e[1;34m$1\e[0m\n"
}

print_message "Limpiando proyecto npm..."

# Eliminar node_modules y otras carpetas de caché locales
for dir in "${CACHE_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        print_message "Eliminando $dir..."
        rm -rf "$dir"
    else
        print_message "$dir no existe, saltando..."
    fi
done

# Eliminar package-lock.json (si existe)
if [ -f "package-lock.json" ]; then
    print_message "Eliminando package-lock.json..."
    rm -f package-lock.json
fi

# Eliminar caché de npm
print_message "Limpiando caché de npm..."
npm cache clean --force

# (Opcional) Eliminar caché de pnpm si lo usas
if command -v pnpm &> /dev/null; then
    print_message "Limpiando caché de pnpm..."
    pnpm store prune
fi

# (Opcional) Eliminar caché de Yarn si lo usas
if command -v yarn &> /dev/null; then
    print_message "Limpiando caché de Yarn..."
    yarn cache clean
fi

# Reinstalar dependencias
print_message "Reinstalando dependencias..."
npm install

print_message "¡Proyecto limpiado exitosamente!"

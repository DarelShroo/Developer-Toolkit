#!/usr/bin/env bash
set -euo pipefail

LIST_FILE="vscode-extensions.txt"

if ! command -v code >/dev/null 2>&1; then
  echo "El comando 'code' no está disponible. Instala VS Code e inténtalo de nuevo." >&2
  exit 1
fi

if [[ ! -f "$LIST_FILE" ]]; then
  echo "No se encontró ${LIST_FILE} con la lista de extensiones." >&2
  exit 1
fi

while IFS= read -r extension; do
  [[ -z "$extension" ]] && continue
  echo "Instalando ${extension}..."
  code --install-extension "${extension}" --force
done < "$LIST_FILE"

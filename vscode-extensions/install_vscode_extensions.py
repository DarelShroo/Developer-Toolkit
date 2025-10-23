#!/usr/bin/env python3

"""Instala extensiones de VS Code en Windows leyendo un fichero de texto."""

from __future__ import annotations

import pathlib
import shutil
import subprocess
import sys

LIST_FILE = pathlib.Path("vscode-extensions.txt")


def find_code_cli() -> str:
    """Devuelve la ruta al ejecutable de VS Code CLI si existe."""
    for candidate in ("code", "code.cmd", "code.exe"):
        path = shutil.which(candidate)
        if path:
            return path
    raise FileNotFoundError(
        "No se encontró la CLI de VS Code ('code'). Abre VS Code, pulsa "
        "Ctrl+Shift+P, ejecuta 'Shell Command: Install 'code' command in PATH' "
        "y vuelve a intentar."
    )


def read_extensions(path: pathlib.Path) -> list[str]:
    """Lee los identificadores de extensión desde el fichero indicado."""
    if not path.exists():
        raise FileNotFoundError(f"No se encontró el fichero {path!s}.")
    extensions: list[str] = []
    for raw_line in path.read_text(encoding="utf-8").splitlines():
        extension = raw_line.strip()
        if extension:
            extensions.append(extension)
    if not extensions:
        raise ValueError(
            f"El fichero {path!s} no contiene identificadores de extensiones."
        )
    return extensions


def install_extensions(code_cli: str, extensions: list[str]) -> None:
    """Instala cada extensión usando la CLI de VS Code."""
    for extension in extensions:
        print(f"Instalando {extension}...")
        result = subprocess.run(
            [code_cli, "--install-extension", extension, "--force"],
            check=False,
            capture_output=True,
            text=True,
        )
        if result.returncode != 0:
            print(
                f"Error instalando {extension}: {result.stderr or result.stdout}",
                file=sys.stderr,
            )
            sys.exit(result.returncode)


def main() -> None:
    try:
        code_cli = find_code_cli()
        extensions = read_extensions(LIST_FILE)
        install_extensions(code_cli, extensions)
    except (FileNotFoundError, ValueError) as exc:
        print(str(exc), file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()

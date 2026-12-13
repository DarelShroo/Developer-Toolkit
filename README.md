# Developer-Toolkit

Herramientas personales de desarrollo: documentación técnica, scripts, automatización, CI/CD y configuración del editor.

Cada carpeta es un **subproyecto independiente**: conserva sus propias dependencias, configuración, recursos e instrucciones de ejecución. No hay un build común; entra en la carpeta del subproyecto y sigue su README.

## Contenido

| Proyecto | Tecnologías | Commits | Periodo | Repositorio original |
|---|---|---:|---|---|
| [docs](docs/) | Markdown (Kotlin, Python 3, Android, Git, GitLab CI, VS Code) | 18 | 2024-04 → 2024-10 | `docs` |
| [scripts](scripts/) | Bash | 1 | 2025-01 → 2025-01 | `Scripts` |
| [ansible](ansible/) | Ansible | 2 | 2020-07 → 2021-06 | `Ansible-Project` |
| [Gitlab-CI](gitlab-ci/) | GitLab CI/CD (YAML) | 5 | 2024-10 → 2024-10 | `Gitlab-CI` |
| [vscode-extensions](vscode-extensions/) | Bash, Python | 1 | 2025-10 → 2025-10 | `vscode_extensions` |

## Historial

Este repositorio se creó reuniendo repositorios independientes **sin perder su historial**: cada proyecto se movió a su carpeta con `git filter-repo --to-subdirectory-filter` y se integró con un *merge* (`--allow-unrelated-histories`). Se conservan todos los commits, autores, fechas y mensajes originales.

Para ver la historia de un proyecto concreto:

```bash
git log -- <carpeta-del-proyecto>/
```

Las ramas secundarias de los repositorios originales se conservan como ramas `archive/<repositorio>/<rama>`:

- `archive/docs/AndroidDocs`
- `archive/docs/python3docs`
- `archive/docs/vscode`

Solo se eliminaron del historial artefactos regenerables (carpetas de compilación, cachés, dependencias descargables) y, en su caso, secretos. El detalle está en el informe de la reorganización.

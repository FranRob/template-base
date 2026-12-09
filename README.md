# template-base

Plantilla de arranque de todo proyecto de CriticalDevs. No depende del stack: trae la forma de trabajar (estructura, versionado, CI, reglas para la IA), no un framework.

## Cómo se arranca un proyecto

En Claude Code, decir: **"Arrancamos proyecto nuevo: <cliente>"**. La skill de arranque hace el resto:

1. Confirma que el anticipo está cobrado (etapa 4). Sin anticipo no se arranca.
2. Crea el repo desde esta plantilla (`gh repo create <nombre> --template <usuario>/template-base --private --clone`).
3. Pregunta el tamaño (chico, mediano o grande) y qué tiene el proyecto (backend, datos personales, mail, servidor).
4. Trae del vault, en su versión actual, la constitución y los planos que aplican a `docs/`.
5. Instala el framework elegido adentro del repo.
6. Escribe la decisión de arquitectura en `docs/decisiones/`.
7. Completa `AGENTS.md`, `.engram/config.json` y release-please, y recorre la compuerta de la fase 2.
8. Primer commit, rama `develop`, push.

## Qué trae

| Archivo | Para qué |
|---|---|
| `AGENTS.md` | Instrucciones para la IA: estándares, comandos, reglas de trabajo |
| `CLAUDE.md` | Importa `AGENTS.md` (Claude Code lee `CLAUDE.md`) |
| `.claude/rules/` | Git y versiones; seguridad base. Siempre activas |
| `docs/` | Se completa en el arranque. Ver `docs/README.md` |
| `.github/workflows/ci.yml` | En cada PR: estructura de la raíz y secretos en el historial |
| `.github/workflows/release-please.yml` | Versión y CHANGELOG automáticos desde los commits |
| `release-please-config.json`, `.release-please-manifest.json`, `version.txt` | Configuración de release-please. En proyectos Node, `version.txt` se borra y la versión vive en `package.json` |
| `.engram/config.json` | Nombre del proyecto para la memoria persistente |
| `.env.example`, `CHANGELOG.md` | Obligatorios en la raíz |

## Qué no trae, a propósito

- **Copias de los planos.** La fuente única es el vault (`F:\20-CriticalDevs\05-Estandares-Tecnicos\`). Se traen al arrancar, para que nunca haya dos versiones.
- **Un framework.** Se instala en el arranque, según el proyecto.
- **Carpetas vacías.** Se crean cuando aparece el primer archivo que las necesita.

## Configuración manual después de crear el repo

- *Settings → Actions → General*: activar "Allow GitHub Actions to create and approve pull requests" (lo necesita release-please).
- La rama por defecto es `main`.

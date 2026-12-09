---
description: Ramas, commits, PRs y versiones. Siempre activo.
---

## Ramas

- `main`: solo producción. Recibe `develop` en releases deliberados.
- `develop`: integración. Todas las ramas de trabajo entran acá.
- Ramas de trabajo: `tipo/descripcion` (`feat/`, `fix/`, `docs/`, `chore/`…), salen de `develop` y vuelven a `develop` por PR. Una por bloque de trabajo.

## Commits y PRs

1. Commits con Conventional Commits: `tipo(alcance): descripción`.
2. El título del PR también sigue Conventional Commits.
3. **Se mergea con merge commit y el mensaje por defecto de GitHub. Nunca squash.** release-please arma el CHANGELOG con los commits de cada PR; el squash rompe su punto de partida y un mensaje de merge con formato convencional duplica la entrada.
4. Si el diff supera ~400 líneas, se divide en PRs encadenados.
5. Nunca varios bloques de trabajo en un solo PR.

## Versiones

- La versión la calcula release-please con SemVer: `feat!` o `BREAKING CHANGE` → mayor; `feat` → menor; `fix`, `perf`, `security`, `revert` → parche; el resto no cambia la versión.
- Para publicar: merge de `develop` a `main`. release-please abre el PR de release; al mergearlo se crea el tag `vX.Y.Z`.
- La v1.0.0 es la primera entrega completa al cliente. Antes, la versión empieza con 0.

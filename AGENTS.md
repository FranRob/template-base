# <nombre-del-proyecto>

<Qué es, para quién, en una línea. Stack principal.>

## Estándares de CriticalDevs

Antes de escribir código, leer:

- `docs/constitucion.md`: los principios que no se negocian.
- `docs/planos/plano-de-proyecto.md`: en qué fase está el proyecto y qué exige su compuerta.
- `docs/decisiones/`: lo que ya se decidió y por qué. No se vuelve a decidir sin motivo nuevo.

Estructura: carpetas por funcionalidad, no por tipo de archivo. Lo que usan dos o más funcionalidades sube a `shared/`; nunca antes. `apps/` solo si hay más de una app.

## Comandos

<Se completa en el arranque.>

```bash
# levantar en local
# correr los tests
# build de producción
```

## Reglas de trabajo

- **Diagnóstico completo antes de arreglar:** identificar todas las causas, enunciarlas y recién después escribir código.
- **Sin mejoras que no se pidieron:** se cambia solo lo pedido.
- **No se commitea** hasta que Franco confirma que la funcionalidad anda de punta a punta.
- **Nada está terminado sin prueba:** toda funcionalidad pasa la skill `definition-of-done` antes de marcarse como hecha.
- Git y versiones: `.claude/rules/git-workflow.md`. Seguridad: `.claude/rules/security.md`.

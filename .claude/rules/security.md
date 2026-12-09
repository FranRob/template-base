---
description: Seguridad base. Siempre activo.
---

Seguro por defecto: ante la duda, se bloquea (principio 4 de `docs/constitucion.md`). El detalle completo está en `docs/planos/`.

- Nunca loguear secretos, tokens, contraseñas ni datos personales.
- Nunca credenciales en el código: siempre variables de entorno, listadas en `.env.example` sin valores.
- Toda entrada se valida en la puerta de entrada, del lado del servidor.
- La autorización se verifica en el servidor; nunca se confía en un ID que manda el cliente.
- Si hay varios clientes o usuarios en la misma base (multi-tenant), toda consulta se limita al que está autenticado.
- Antes de sumar una dependencia: que tenga mantenimiento reciente y ninguna vulnerabilidad crítica conocida.

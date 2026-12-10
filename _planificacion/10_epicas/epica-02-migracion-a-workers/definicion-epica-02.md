# Épica 02 · Migración a Cloudflare Workers y Web Analytics

- **Estado:** Pendiente
- **Objetivo:** servir el sitio desde Cloudflare Workers con la configuración de despliegue versionada en el repositorio y conservar Cloudflare Web Analytics (ya activo en producción) con su forma de activación decidida, sin empeorar las cifras de la línea base de producción.

## Alcance

1. Documentar la configuración actual del proyecto en Cloudflare Pages (AUD-01-010), incluidos los scripts que Cloudflare inyecta hoy (el *beacon* de Web Analytics y `email-decode.min.js`) y las redirecciones de dominio.
2. Configuración de Workers con recursos estáticos versionada en el repositorio.
3. Despliegue en Workers y verificación contra `linea-base-produccion.md`.
4. Cloudflare Web Analytics: ya está activo en producción (la línea base 01-02, del 2026-12-10, observó que Cloudflare inyecta `static.cloudflareinsights.com/beacon.min.js` en las cinco páginas), pero no está en el repositorio. Se decide en una RDA si sigue inyectado por Cloudflare o pasa al HTML versionado, y se comprueba que sigue funcionando después de la migración.
5. Decidir si `https://natalia-martinez.pages.dev` redirige al canónico `https://nataliamartinez.cl` (hoy responde `200` sin redirigir; decisión del desarrollador del 2026-12-10).

## Fuera de alcance

- Lógica de servidor en el Worker (formularios, APIs): si aparece, se propone y se revisa el nivel de proceso (RDA-001).
- Cambios de contenido o de diseño.

## Iteraciones

Se escriben en detalle al cerrar la Épica 01. Nombres previstos:

| Iteración | Nombre |
| :-------- | :----- |
| 02-01 | Inventario de la configuración actual de Cloudflare Pages |
| 02-02 | Configuración de Workers con recursos estáticos |
| 02-03 | Despliegue en Workers y verificación contra la línea base |
| 02-04 | Cloudflare Web Analytics versionado y verificado tras la migración |

## Decisiones de la épica

- El agente prepara y verifica; el despliegue, el DNS y la configuración del panel de Cloudflare los hace solo el desarrollador (`AGENTS.md`, sección 7).
- La migración se registra como una RDA nueva que reemplaza a RDA-003.

## Reglas comunes de la épica

- Antes de crear la configuración de Workers, `.gitignore` incluye `.dev.vars` y `.wrangler/`, que hoy no están (editarlo requiere consulta).
- Ninguna iteración cambia el aspecto visual del sitio.

## Criterio de término

- El sitio responde desde Workers en el dominio de producción, con las cinco páginas y sus recursos sin errores (códigos HTTP y consola medidos).
- Peso y número de peticiones por página iguales o menores que en `linea-base-produccion.md`, que ya incluye el *beacon* de Web Analytics.
- Web Analytics sigue registrando visitas después de la migración, según el panel de Cloudflare (evidencia del desarrollador).
- `https://natalia-martinez.pages.dev` queda con su comportamiento decidido (redirige al canónico o se mantiene), comprobado con su código HTTP.

## Cierre

Al cerrar la épica se escribe `bitacoras/bitacora-02-cierre.md`, con la revisión al cierre. Aquí solo se enlaza.

- **Bitácora de cierre:** —

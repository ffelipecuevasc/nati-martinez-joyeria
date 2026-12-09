# Épica 02 · Migración a Cloudflare Workers y Web Analytics

- **Estado:** Pendiente
- **Objetivo:** servir el sitio desde Cloudflare Workers con la configuración de despliegue versionada en el repositorio y activar Cloudflare Web Analytics, sin empeorar las cifras de la línea base de producción.

## Alcance

1. Documentar la configuración actual del proyecto en Cloudflare Pages (AUD-01-010).
2. Configuración de Workers con recursos estáticos versionada en el repositorio.
3. Despliegue en Workers y verificación contra `linea-base-produccion.md`.
4. Cloudflare Web Analytics activado, con su forma de activación decidida en una RDA.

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
| 02-04 | Cloudflare Web Analytics |

## Decisiones de la épica

- El agente prepara y verifica; el despliegue, el DNS y la configuración del panel de Cloudflare los hace solo el desarrollador (`AGENTS.md`, sección 7).
- La migración se registra como una RDA nueva que reemplaza a RDA-003.

## Reglas comunes de la épica

- Antes de crear la configuración de Workers, `.gitignore` incluye `.dev.vars` y `.wrangler/`, que hoy no están (editarlo requiere consulta).
- Ninguna iteración cambia el aspecto visual del sitio.

## Criterio de término

- El sitio responde desde Workers en el dominio de producción, con las cinco páginas y sus recursos sin errores (códigos HTTP y consola medidos).
- Peso y número de peticiones por página iguales o menores que en `linea-base-produccion.md`, salvo lo que agregue Web Analytics, medido y aceptado por el desarrollador.
- Web Analytics registra visitas, según el panel de Cloudflare (evidencia del desarrollador).

## Cierre

Al cerrar la épica se escribe `bitacoras/bitacora-02-cierre.md`, con la revisión al cierre. Aquí solo se enlaza.

- **Bitácora de cierre:** —

# Iteración 02-04 · Cloudflare Web Analytics decidido para la migración

- **Épica:** 02 · Migración a Cloudflare Workers y Web Analytics
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/02-04-web-analytics-para-la-migracion
- **Depende de:** 02-01
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-003; RDA nueva de esta iteración
- **Hallazgos que cierra:** —

## Objetivo

Decidir en una RDA cómo se activa Cloudflare Web Analytics cuando el sitio se sirva desde Workers, y dejarlo listo antes del cambio de DNS, para que no haya días sin registro de visitas.

**Iteración obligatoria:** debe quedar `Terminada` antes del paso 2 de la 02-05 (quitar el dominio del proyecto de Pages). Motivo: la 02-01 confirmó que el *beacon* lo inyecta el proyecto de Pages, así que desaparece en cuanto el dominio deja Pages.

## Punto de partida

- Línea base 01-02: Cloudflare inyecta `static.cloudflareinsights.com/beacon.min.js` en las cinco páginas; el repositorio no lo incluye.
- La 02-01 confirmó con el panel (2026-12-10) que Web Analytics está activado desde el proyecto de Pages («Web analytics is enabled») y que la zona no lo activa por separado; el *beacon* lleva el comentario «Cloudflare Pages Analytics» y aparece también en `pages.dev` (bitácora 02-01, tablas 1 y 6). Al dejar de servir desde Pages, el *beacon* desaparece.
- AGENTS.md §9.13: agregar un script de terceros requiere consulta; el *beacon* ya se carga hoy, así que no es un recurso nuevo para el visitante.

## Alcance y entregables

- RDA nueva «Activación de Cloudflare Web Analytics» con una de estas opciones:
  - **A · Inyectado por Cloudflare, nada en el repositorio**, en una de dos variantes (los pasos exactos del panel los confirma el desarrollador):
    - **A1 · Inyección automática en la zona:** activar Web Analytics con «automatic setup» para `nataliamartinez.cl`.
    - **A2 · Reutilizar el sitio de Web Analytics existente** (el que hoy usa el proyecto de Pages), para conservar el historial de visitas en un solo sitio.
  - **B · Versionado en el HTML:** la etiqueta `<script defer src="https://static.cloudflareinsights.com/beacon.min.js" data-cf-beacon='{"token": "…"}'>` al final del `<body>` de las cinco páginas, antes del módulo propio. Sin JavaScript en línea (AGENTS.md §9.6).
- Si se elige B: el cambio en las cinco páginas y la propuesta a `DESIGN.md` o `README.md` sobre recursos de terceros, si lo citan.
- Los pasos exactos que el desarrollador sigue en la 02-05 para que el *beacon* siga presente después del cambio de DNS.

## Plan técnico

- **Criterio de elección:** la opción más simple que no deje un hueco de registro ni duplique el *beacon*. A no toca el repositorio pero deja la configuración fuera de él (lo que la épica busca evitar); B la versiona, pero exige desactivar la inyección automática para no contar cada visita dos veces.
- **Duplicado:** con B, una página no debe cargar el *beacon* dos veces. Se verifica contando `cloudflareinsights` en el HTML publicado (02-05).
- **Token:** el token de Web Analytics es público (va en el HTML de cualquier sitio que lo use); no es un secreto. Igual no se escribe en la bitácora.
- **Rendimiento:** el *beacon* ya está en la línea base §1.7 (Lighthouse lo cuenta en peso y peticiones). Mantenerlo permite comparar la 02-06 contra esa cifra sin ajustes.

## Tareas

1. Lee la respuesta del desarrollador en la 02-01 sobre la activación actual de Web Analytics.
2. Escribe en el chat las opciones A1, A2 y B con lo que implica cada una para este sitio (historial de visitas, doble conteo, qué queda versionado), y espera la decisión del desarrollador.
3. Escribe la RDA con la decisión.
4. Solo con B: pide el token al desarrollador y agrega la etiqueta en las cinco páginas (`public/*.html`), idéntica en todas, al final del `<body>` y antes de `index.js`.
5. Solo con B: sirve `public/` en local y comprueba con `curl` que cada página tiene exactamente una etiqueta del *beacon*, y con Playwright que la consola no tiene errores nuevos (el *beacon* bloqueado por `--allowed-origins` es el error esperado de la línea base §1.3).
6. Escribe en la bitácora los pasos que el desarrollador seguirá en la 02-05 (A1, A2 o B) y en qué momento respecto del cambio de dominio, para que no haya hueco de registro ni doble *beacon*; actualiza el registro.

## Tareas del desarrollador

1. Elegir entre A1, A2 y B.
2. Con B: entregar el token del sitio de Web Analytics.

## Criterios de aceptación

- [ ] RDA nueva en `decisiones.md` con la opción elegida, aceptada por el desarrollador, y su fila en la tabla índice.
- [ ] Con B: `grep -c 'static.cloudflareinsights.com/beacon.min.js'` da 1 en cada una de las cinco páginas del repositorio, y la consola en local solo muestra el error esperado del *beacon* bloqueado.
- [ ] Pasos para la 02-05 escritos en la bitácora, con el momento de cada uno respecto del cambio de dominio y la verificación que los comprueba (código del *beacon* en el HTML publicado y visitas en el panel).
- [ ] La iteración queda `Terminada` antes de que el desarrollador quite el dominio del proyecto de Pages (registro: fecha de cierre de la 02-04 anterior a la del paso 2 de la 02-05).

## Riesgos

- Doble conteo si conviven B y la inyección automática: se evita con los pasos de la 02-05 y se detecta contando el *beacon* en el HTML publicado.
- Hueco de registro si se cambia el DNS antes de tener lista la opción elegida: por eso esta iteración va antes de la 02-05.

## Fuera de alcance

- Agregar otra analítica o eventos personalizados.
- Cambiar el DNS o el panel (02-05).

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Decisión A1, A2 o B (PENDIENTE_DESARROLLADOR).
- Con B, el token de Web Analytics.

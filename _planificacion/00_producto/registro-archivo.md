# Registro archivado

Filas de `registro-pendientes.md` que ya no se trabajan: iteraciones y elementos de backlog de épicas cerradas, decisiones resueltas y las filas más antiguas del historial. **Lo archivado no se edita**; si algo cambia, se agrega una fila nueva en `registro-pendientes.md` que lo diga.

- **Creado:** 2026-12-12, al cerrar la Épica 02

---

## Épica 02 · Migración a Cloudflare Workers y Web Analytics (cerrada el 2026-12-12)

Bitácora de cierre: [bitacora-02-cierre.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-cierre.md).

### Estado de las iteraciones

| Iteración | Nombre | Épica | Estado | Depende de | Bitácoras |
| :-------- | :----- | :---- | :----- | :--------- | :-------- |
| 02-01 | [Inventario de la configuración actual de Cloudflare Pages](../10_epicas/epica-02-migracion-a-workers/iteracion-02-01-inventario-cloudflare-pages.md) | 02 | Terminada | 01-06 | [bitacora-02-01.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-01.md) |
| 02-02 | [Sitio publicable en la carpeta `public/`](../10_epicas/epica-02-migracion-a-workers/iteracion-02-02-sitio-en-carpeta-public.md) | 02 | Terminada | 02-01 | [bitacora-02-02.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02.md) · [bitacora-02-02-correccion.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02-correccion.md) · [bitacora-02-02-produccion.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02-produccion.md) · [bitacora-02-02-produccion-2.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02-produccion-2.md) · [bitacora-02-02-produccion-3.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02-produccion-3.md) |
| 02-03 | [Configuración de Workers con recursos estáticos](../10_epicas/epica-02-migracion-a-workers/iteracion-02-03-configuracion-workers.md) | 02 | Terminada | 02-02 | [bitacora-02-03.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-03.md) · [bitacora-02-03-produccion.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-03-produccion.md) |
| 02-04 | [Cloudflare Web Analytics decidido para la migración](../10_epicas/epica-02-migracion-a-workers/iteracion-02-04-web-analytics-para-la-migracion.md) | 02 | Terminada | 02-01 | [bitacora-02-04.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-04.md) · [bitacora-02-04-produccion.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-04-produccion.md) |
| 02-05 | [Despliegue en Workers y cambio de DNS](../10_epicas/epica-02-migracion-a-workers/iteracion-02-05-despliegue-workers-y-dns.md) | 02 | Terminada | 02-03, 02-04 | [bitacora-02-05.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-05.md) · [bitacora-02-05-cierre.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-05-cierre.md) · [bitacora-02-05-cierre-2.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-05-cierre-2.md) · [bitacora-02-05-cierre-3.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-05-cierre-3.md) · [bitacora-02-05-cierre-4.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-05-cierre-4.md) |
| 02-06 | [Rendimiento en Workers contra la línea base](../10_epicas/epica-02-migracion-a-workers/iteracion-02-06-rendimiento-contra-linea-base.md) | 02 | Terminada | 02-05 | [bitacora-02-06.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-06.md) · [bitacora-02-06-decisiones.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-06-decisiones.md) |

### Backlog

| Prioridad | Elemento | Tipo | Especificación | Iteración | Estado |
| :-------- | :------- | :--- | :------------- | :-------- | :----- |
| Media | Inventario de la configuración actual de Cloudflare Pages: compilación, rutas, cabeceras, redirecciones, scripts inyectados y archivos internos publicados (AUD-01-010) | Técnico | — | 02-01 | Terminada |
| Media | Sitio publicable en `public/`, con `.dev.vars` y `.wrangler/` en `.gitignore` | Técnico | — | 02-02 | Terminada |
| Media | Migrar el sitio a Cloudflare Workers con la configuración versionada y URL limpias (AUD-01-010; 02-03 Terminada: configuración versionada, AUD-01-010 parcial y sin efecto aún en producción, se cierra en la 02-05; 02-05 Terminada el 2026-12-12: en producción desde el Worker, desplegado por Workers Builds desde `main` y verificado; AUD-01-010 cerrado) | Técnico | — | 02-03, 02-05 | Terminada |
| Media | Cloudflare Web Analytics: *snippet* manual versionado en las cinco páginas con el token del sitio `nataliamartinez.cl` (RDA-013, B2); 02-04 Terminada (publicado, dos *beacons* por página hasta el DNS, el manual contó la visita de prueba); tras el cambio de DNS queda un *beacon* por página (02-05); 02-05 Terminada con evidencia indirecta (*cumplido por decisión*: sin prueba de visitas posteriores al corte; revisar Page views es un seguimiento sugerido, no bloqueante) | Técnico | — | 02-04, 02-05 | Terminada |
| Media | `natalia-martinez.pages.dev` y `*.workers.dev` desactivados o con redirección al canónico. Medido el 2026-12-12: `pages.dev` no existe (Pages borrado el 2026-12-11, antes del corte) y `*.workers.dev` responde `404` | Técnico | — | 02-05 | Hecho |
| Media | Verificar que las copias antiguas de `/AGENTS.md`, `/README.md`, `/package.json`, `/_planificacion/README.md`, `/.claude/settings.json` y `/.mcp.json` dejaron de servirse en el dominio (riesgo aceptado de la 02-02). Medido el 2026-12-12 tras el cambio de dominio: 24 pedidos (`HEAD` y `GET`, con y sin `?cb=`) → `404` sin cuerpo | Técnico | — | 02-05 | Hecho |
| Media | Rendimiento en Workers igual o mejor que la línea base §1.7 (peso, peticiones y Lighthouse móvil, mediana de 3). Medido el 2026-12-12: Lighthouse no concluyente en las 30 comparaciones, peticiones iguales o menores y `woff2` idénticos; el peso total sube entre 0,15 % y 0,38 % en galería, taller y clases, aceptado por el desarrollador sin destino (*incumplido aceptado*, causa no atribuible) | Técnico | — | 02-06 | Terminada |

### Decisiones resueltas

| Tema | RDA o hallazgo | Responsable |
| :--- | :------------- | :---------- |
| Código de las redirecciones de URL limpias: Workers documenta `307` con `auto-trailing-slash` (`/galeria.html`, `/galeria/`) y Pages responde hoy `308`. Opciones: aceptar `307` y ajustar el criterio de término de la épica, o forzar `308` con `public/_redirects` (reglas para los `.html`, `/index.html` y la barra final). Recomendación: decidir con la medición de `wrangler dev` de la 02-03; si se confirma `307`, forzar `308` para no cambiar redirecciones ya indexadas. **Decidido el 2026-12-11:** el criterio de la épica sigue en `308` y su definición no cambia; la 02-03 mide en `wrangler dev` (lo ejecuta el desarrollador) qué código da cada `html_handling`, y si Workers no da `308` el agente informa las opciones y el desarrollador decide entonces | 02-03, 02-05 | Desarrollador |
| Orden entre la 02-02 (mueve el sitio a `public/`) y la Épica 04, cuyas iteraciones citan rutas de la raíz. **Decidido el 2026-12-11:** la 02-02 va antes de la Épica 04; las rutas de las iteraciones 04-01 a 04-08 se actualizan al cerrar la 02-02, en un solo pase solo de documentos `.md` y sin tocar código | 02-02, Épica 04 | Desarrollador (decidido) |

## Historial archivado

| Fecha | Cambio |
| :---- | :----- |
| 2026-12-08 | Creación de la documentación del proyecto: nivel pequeño, 3 épicas y 5 iteraciones previstas; Épica 00 (línea base) y [Auditoría 01](auditorias/auditoria-01.md) sobre el commit `7817753`. Los commits pasan del formato `Fase N - …` a `Épica N - Iteración NN-NN: …`. |
| 2026-12-08 | Épica 04 · Refinamiento visual creada con 8 iteraciones, tras aprobar la vista previa del inicio ([RDA-009](decisiones.md)); [Auditoría 02](auditorias/auditoria-02.md) de diseño con 8 hallazgos. |
| 2026-12-10 | Iteración 01-01 en revisión: `.mcp.json` con `@playwright/mcp@0.0.86` vía `pnpm dlx`; el desarrollador aplicó la propuesta de `deny` para `browser_run_code_unsafe` y `browser_drop`; RDA-008 aceptada ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-01.md)). |
| 2026-12-10 | Se cierra el `PENDIENTE_DESARROLLADOR` del dominio de producción: `https://natalia-martinez.pages.dev`, `https://nataliamartinez.cl` y `https://www.nataliamartinez.cl`, ya en `--allowed-origins` de `.mcp.json`. Queda por decidir el canónico y las redirecciones. |
| 2026-12-10 | Se aplican las propuestas de la 01-01: actualización de RDA-008 (`pnpm dlx`, `deny` nuevo, `--bind 127.0.0.1`, sin `filename`), plan técnico de la iteración con `pnpm dlx` y navegador con ventana visible; queda solo la propuesta de `--output-dir` ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-01.md)). |
| 2026-12-10 | Iteración 01-01 Terminada tras la revisión del desarrollador ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-01.md)). |
| 2026-12-10 | El desarrollador fija el dominio canónico `https://nataliamartinez.cl` al iniciar la 01-02. |
| 2026-12-10 | Iteración 01-02 en revisión: [línea base de producción](linea-base-produccion.md) creada, con Material Symbols como principal peso y Lighthouse móvil 56–73 en una corrida única ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-02.md)). |
| 2026-12-10 | Ajustes de la revisión de la 01-02: Lighthouse móvil pasa a mediana de 3 corridas por página (puntaje 70–74, LCP 8,8–10,0 s) e INP queda «sin datos» ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-02.md)). |
| 2026-12-10 | Decisiones del desarrollador: `pages.dev` no redirige por ahora (Épica 02); los enlaces siguen con `.html` y `canonical`/`og:url` de la 01-03 usan la URL limpia; se reduce Material Symbols en una iteración nueva de la Épica 01; Web Analytics de la Épica 02 se reformula porque ya está activo. Propuesta P-003 para `AGENTS.md` §1. |
| 2026-12-10 | Iteración [01-06 · Reducción de la fuente de íconos](../10_epicas/epica-01-estabilizacion-y-medicion/iteracion-01-06-reduccion-fuente-iconos.md) creada (Pendiente, depende de 01-02); la 04-01 pasa a depender también de 01-06. Regla de `icon_names` en las iteraciones 04-01 a 04-07 y propuesta P-004 para `DESIGN.md`. |
| 2026-12-10 | Iteración 01-02 Terminada tras la revisión del desarrollador ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-02.md)). |
| 2026-12-10 | Iteración 01-03 en revisión: description, canonical y Open Graph en las cinco páginas; `og-imagen.jpg` de 1200 × 630 (206 677 B); `<h1 class="sr-only">` en contacto; AUD-01-005 y AUD-01-006 cerrados; se decide `og:image` y se propone P-005 ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-03.md)). |

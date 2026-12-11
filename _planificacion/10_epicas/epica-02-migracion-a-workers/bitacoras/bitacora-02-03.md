# Bitácora 02-03 · Configuración de Workers con recursos estáticos

- **Fecha:** 2026-12-11
- **Agente:** Claude Code · Claude Sonnet 5.5
- **Rama:** iteracion/02-03-configuracion-workers
- **Estado final:** En revisión

## Resumen

Se versionó en `wrangler.jsonc` un Worker de solo recursos estáticos (`natalia-martinez`, `public/`, `404-page`, sin `workers_dev` ni vistas previas) y se midió en `wrangler dev` lo que Workers hace por defecto. Workers redirigía con `307`, no enviaba `nosniff` ni `referrer-policy` y, sin `404.html`, respondía `404` sin cuerpo. Por decisión del desarrollador se agregaron `public/_redirects` (9 reglas en `308`) y `public/_headers` (dos cabeceras), y la remedición dio todo en orden. **Cambio de comportamiento visible aceptado por el desarrollador:** una ruta inexistente hoy muestra el inicio con `200`; con esto responde un `404` sin cuerpo, es decir, una página en blanco. El `--dry-run` terminó sin errores. Todo se midió en local; nada se desplegó ni se midió en producción.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `wrangler.jsonc` | Nuevo: `name`, `compatibility_date`, `assets` (`./public`, `auto-trailing-slash`, `404-page`), `workers_dev: false`, `preview_urls: false`; sin `main` ni `routes` |
| `public/_redirects` | Nuevo: 9 reglas en `308` (4 `.html`, `/index.html` y 4 URL con barra final), sin comodines |
| `public/_headers` | Nuevo: `X-Content-Type-Options: nosniff` y `Referrer-Policy: strict-origin-when-cross-origin` para `/*` |
| `_planificacion/00_producto/decisiones.md` | RDA-012 «Hosting en Cloudflare Workers con recursos estáticos», `Propuesta` |
| `_planificacion/00_producto/registro-pendientes.md` | Estado, decisiones retiradas de la sección 5, propuesta de la página 404, historial y corrección «causa probable» |
| `_planificacion/10_epicas/epica-02-migracion-a-workers/iteracion-02-03-configuracion-workers.md` | Decisiones, plan técnico, criterios con evidencia y «Evidencia del desarrollador» |

## Verificación

**Versión y fecha** (`pnpm view`, 2026-12-11; `wrangler` no se ejecutó): `4.173.1` (estable, 2026-12-10 18:44 UTC, `engines.node` `>=22.19.0`) y `4.172.1` (2026-12-08 23:36 UTC, `workerd` 1.20261207.1, `>=22.12.0`). El desarrollador eligió la `4.172.1` porque el build de Pages usa Node 22.13.0. La `compatibility_date` `2026-12-07` es una **inferencia** del número de `workerd`, no una comprobación.

**`wrangler.jsonc`:** releído y analizado con un analizador de JSON estricto tras quitar los comentarios: cinco claves, sin `main`, sin `routes`, sin claves fuera del plan.

**Primera medición** (`curl` contra `wrangler dev` en `127.0.0.1:8787`, 19:11 UTC, sin `_headers` ni `_redirects`):
- Las cinco URL limpias: `200`, `text/html; charset=utf-8`, tamaño igual al archivo local.
- Los 4 `.html`, `/index.html` y `/galeria/`: **`307`** a la URL limpia (Pages responde `308`).
- 13 recursos de `static/`: `200` y tamaño igual al local (`.js` con `text/javascript; charset=utf-8`).
- `/no-existe` y `/static/no-existe.css`: **`404`, sin `Content-Type`, 0 B**, con `GET` y `HEAD`.
- `/AGENTS.md`, `/package.json` y `/_planificacion/README.md`: `404`, 0 B. `/static/css/input/styles.css`: `200` con su CSS.
- `/` y `tailwind.css`: **sin** `x-content-type-options` ni `referrer-policy`; `Cache-Control: public, max-age=0, must-revalidate`; sin `Access-Control-Allow-Origin` ni `Link`.

**Archivos nuevos**, validados con un script de solo lectura: 9 reglas, orígenes únicos, todas `308`, sin comodines ni destino que sea origen de otra regla, cada destino con su página en `public/`; `_headers` con exactamente las dos cabeceras aprobadas.

**Remedición** (19:34 UTC, tras reiniciar `wrangler dev`):
- 9 redirecciones: `308` a la URL limpia correcta; con `curl -L --max-redirs 5` terminan en `200` tras 1 salto y con código 0, sin bucles. `_redirects` prevalece sobre `html_handling` (antes `307`) y conserva la consulta (`/galeria.html?x=1` → `/galeria?x=1`).
- `nosniff` y `strict-origin-when-cross-origin` con el valor exacto en `/`, `/galeria`, `tailwind.css`, `index.js`, `og-imagen.jpg` y `favicon.svg`; también en la respuesta `308` y en el `404`. Sin `Access-Control-Allow-Origin` ni `Link`.
- `/_headers` y `/_redirects`: `404`, 0 B, con `GET` y `HEAD`.
- `404` de rutas inexistentes y documentos internos: igual que antes. 12 de 12 recursos iguales al local. Cinco URL limpias en `200`.
- Fuera de las 9 reglas, informativo: `/index` → `307 /`; `/index/` → `307 /index`; `/galeria.html/` y `/Galeria` → `404`. No se midieron en Pages.

**`wrangler deploy --dry-run`** (salida entregada por el desarrollador, PowerShell 7.7.1, `WRANGLER_SEND_METRICS=false`):
`wrangler 4.172.1 (update available 4.173.1)` · `Read 33 files from the assets directory …\public` · `Total Upload: 0.44 KiB / gzip: 0.31 KiB` · `No bindings found.` · `--dry-run: exiting now.` Sin error, sin petición de sesión de Cloudflare, sin scripts de instalación bloqueados y sin advertencias.

**Conteo de archivos:** `public/` tiene 20 archivos y 13 carpetas (`find`); 20 + 13 = 33. La coincidencia sugiere que `wrangler` cuenta también las carpetas, pero eso es una **hipótesis**: la salida no lista los archivos.

**Documentación de Cloudflare** (consultada el 2026-12-11 con un subagente de solo lectura): `_headers` y `_redirects` no se sirven como archivos; `308` es un código admitido; las redirecciones se ejecutan antes que las cabeceras; `_headers` no se aplica a respuestas generadas por código de Worker. **No consta:** el orden entre `_redirects` y `html_handling`, advertencias de bucles, y qué hace un build de Pages conectado a Git con un `wrangler.jsonc` sin `pages_build_output_dir` o con la clave `assets`.

**No aplica:** `pnpm run build` y la revisión a 390, 768 y 1440 px, porque no cambió HTML, CSS ni JavaScript.

## Criterios de aceptación

- [x] `wrangler.jsonc` con `assets.directory` `./public`, `html_handling` explícito, `404-page`, `workers_dev: false`, `preview_urls: false` y sin `main` (lectura y análisis del archivo).
- [x] `wrangler deploy --dry-run` termina sin errores y lee solo `public/`: la salida nombra únicamente ese directorio y su conteo (33) coincide con 20 archivos y 13 carpetas de `public/`. No lista los archivos uno a uno.
- [x] Cinco URL limpias en `200`; los 4 `.html` en `308` a la URL limpia (remedición).
- [x] `/index.html` y las URL con barra final en `308`, sin bucles, con la combinación con `html_handling` medida.
- [x] `nosniff` y `referrer-policy` en `/`, `tailwind.css` y un recurso de `static/`, y `/_headers` y `/_redirects` sin servirse.
- [x] Ruta inexistente en `404` (sin cuerpo ni `Content-Type`, aceptado por el desarrollador) y documentos internos en `404`; `styles.css` en `200`.
- [x] RDA-012 en `decisiones.md`, `Propuesta`, con su fila en la tabla.

## Diferencias entre lo planificado y lo encontrado

- **Redirecciones:** la documentación decía `307` y se confirmó. El plan ya preveía decidir entre aceptarlo o forzar `308`; el desarrollador eligió `public/_redirects`.
- **Cabeceras:** Workers no envía `nosniff` ni `referrer-policy`, como anticipaba la documentación; de ahí `public/_headers`.
- **`404-page` sin `404.html`:** el plan suponía que Workers respondería «según lo decidido»; respondió `404` sin cuerpo ni `Content-Type`. Hubo condición de parada y el desarrollador la aceptó.
- **Versión:** el agente propuso la `4.173.1` y el desarrollador eligió la `4.172.1` por el Node del build de Pages.
- **Hallazgos que cierra:** la iteración y la 02-05 listan AUD-01-010. No se cerró aquí (ver «Pendientes»).

## No se pudo verificar

- Las primeras líneas de `wrangler dev`: no se entregaron, así que no sé si ajustó la `compatibility_date`. El `--dry-run` no mostró advertencia alguna, lo que es una evidencia débil.
- Nada de lo medido en producción ni dentro de Pages: todo es `wrangler dev` local.
- El efecto en Pages al fusionar: procesará `public/_headers` y `public/_redirects` y leerá `wrangler.jsonc`, que la documentación no describe.
- La lista de archivos del `--dry-run` y la causa del 33.
- Las variantes `/index`, `/index/`, `/galeria.html/` y `/Galeria` frente a Pages.

## Revisión manual del desarrollador

- Tras fusionar, mirar el registro del despliegue de Pages (`wrangler.jsonc`, `_headers`, `_redirects`) y repetir la verificación de producción de la 02-02; la vía de vuelta es el «Rollback».
- Comprobar en un navegador, ya desplegado en la 02-05, cómo se ve la página en blanco del `404`.

## Decisiones tomadas

- [RDA-012](../../../00_producto/decisiones.md) en `Propuesta`; al aceptarse en la 02-05 reemplaza a RDA-003.
- Del desarrollador, 2026-12-11: Worker `natalia-martinez` con `workers_dev: false`; `404-page` sin crear `404.html`; descartar `Access-Control-Allow-Origin: *` y `Link`; `wrangler@4.172.1` y `compatibility_date` `2026-12-07`; el `404` sin cuerpo como `404` real y cambio visible; opción B para las redirecciones; `public/_headers` con dos cabeceras; el `text/javascript` de los `.js` como cambio benigno.
- Propuesta fuera de alcance, sin planificar: «Página 404 propia (`public/404.html`)», con su impacto en las Épicas 04, 05 y 06.

## Pendientes y riesgos

- **404 en blanco:** cambio visible hasta que exista una página 404 propia.
- **Fusión antes de la 02-05:** afecta a Pages (ver «No se pudo verificar»).
- **Node del despliegue:** la `4.173.1` exigiría Node ≥ 22.19.0; el build de Pages usa 22.13.0. Importa en la 02-05 si el despliegue es con Workers Builds.
- **AUD-01-010:** queda abierto hasta decidir si se cierra con esta iteración o con la 02-05, cuando la configuración rija en producción.
- **Épica 05:** su definición dice que la página 404 depende de `not_found_handling`; no se tocó, por indicación del desarrollador.
- **Archivos del repositorio:** `.wrangler/` queda ignorado; `wrangler.jsonc`, `public/_headers` y `public/_redirects` están sin confirmar.

## Despliegue

No se despliega en esta iteración (el cambio de dominio es de la 02-05).

## Revisión

- **Resultado frente al objetivo:** cumplido en local. La configuración está versionada y reproduce el comportamiento de hoy (URL limpias, `308`, cabeceras), salvo el `404`, que cambia por decisión.
- **Qué aprendimos:** (1) los valores por defecto de Workers difieren de Pages en el código de redirección, las cabeceras y el `404`, y solo se supo midiendo; (2) fusionar archivos de Workers en `public/` afecta a Pages mientras Pages siga sirviendo el sitio; (3) la documentación no cubre la combinación de `_redirects` con `html_handling`, así que la medición fue la única fuente.
- **Qué cambia para lo que sigue:** la 02-05 debe medir `404`, redirecciones y cabeceras también en producción y definir el Node del despliegue; la Épica 05 mantiene `_headers` y `_redirects` en `public/` y debe verificar que lleguen a `dist/`.

## Commit sugerido

`Épica 02 - Iteración 02-03: agrega wrangler.jsonc, public/_headers y public/_redirects (308), mide en wrangler dev y deja la RDA-012 en Propuesta; la iteración queda En revisión`

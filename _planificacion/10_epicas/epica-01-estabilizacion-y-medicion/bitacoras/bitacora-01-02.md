# Bitácora 01-02 · Línea base de producción

- **Fecha:** 2026-12-10
- **Agente:** Claude Code (Opus 5.5)
- **Rama:** iteracion/01-02-linea-base-produccion
- **Estado final:** En revisión

## Resumen

Se midieron las cinco páginas del dominio canónico `https://nataliamartinez.cl`, que el desarrollador definió al iniciar la iteración. Las peticiones y la consola se tomaron con Playwright MCP; los bytes transferidos y los códigos HTTP, con `curl`; LCP, CLS y el puntaje, con Lighthouse móvil vía `pnpm dlx`, aprobado por el desarrollador. Las cifras quedan en `00_producto/linea-base-produccion.md`. El hallazgo principal es que la fuente Material Symbols pesa 1,15 MB y es el 66 % al 89 % del peso de cada página.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `_planificacion/00_producto/linea-base-produccion.md` | Nuevo, desde su plantilla |
| `_planificacion/10_epicas/epica-01-estabilizacion-y-medicion/iteracion-01-02-linea-base-produccion.md` | Estado, criterios con evidencia, «Evidencia del desarrollador» (INP) y dato del dominio resuelto |
| `_planificacion/10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-02.md` | Nuevo |
| `_planificacion/00_producto/registro-pendientes.md` | Estado, backlog, decisión del canónico, propuestas e historial |

No se tocó código ni configuración, así que no hubo `pnpm run build`.

## Verificación

- `git status` / `git branch` al inicio: `main`, limpio, en `0a9cd49`. Rama creada con aprobación.
- **Playwright** (390 × 844, `--isolated`, `browser_close` entre páginas): `/` 28 peticiones, `/galeria` 22, `/taller` 22, `/clases` 20, `/contacto` 21. Todas `200`, salvo el *beacon* de Cloudflare, bloqueado por `--allowed-origins`.
- **Consola:** 1 error por página, siempre `ERR_BLOCKED_BY_CLIENT` en `static.cloudflareinsights.com/beacon.min.js`; 0 advertencias.
- **Redirecciones (`curl -w '%{http_code} %{redirect_url}'`):** `www` → 301 al canónico; `http://` → 301; `natalia-martinez.pages.dev` → 200 sin redirigir; `galeria.html` → 308 a `/galeria`.
- **Bytes:** `curl` con `Accept-Encoding: br, gzip` y sin descomprimir (`tailwind.css` llega en 7 159 B con `br`, frente a 31 747 B sin comprimir). Las imágenes se pidieron con el `Accept` de Chrome, porque Unsplash cambia de formato (AVIF) según esa cabecera.
- **CSS:** `sha1sum` del archivo de producción y del repositorio, ambos `6ac0f8090b49…` y 31 747 B.
- **Imágenes:** `grep -noE` sobre `*.html` → 18 URL; las 18 responden `200`.
- **Lighthouse 12.8.2:** cinco corridas con `exit=0`; puntajes de 56 a 73 y LCP de 9,0 a 10,1 s (tabla 1.6 de la línea base).
- Al final: `browser_close`; no quedó ningún servidor local, porque no se usó.

## Criterios de aceptación

- [x] Peticiones y peso por página, con fecha y fuente: tabla 1.2.
- [x] 18 imágenes con su código HTTP: tabla 1.5.
- [x] LCP, CLS y Lighthouse móvil por página: tabla 1.6.
- [x] Sin datos personales: el documento solo tiene conteos, bytes, tiempos, fechas, estados y rutas.

## Diferencias entre lo planificado y lo encontrado

- **Producción ya carga Cloudflare Web Analytics**, aunque el repositorio no lo incluye: Cloudflare inyecta el *beacon*. La Épica 02 da por pendiente «activar Web Analytics».
- Cloudflare también inyecta `email-decode.min.js` (ofuscación de correos) en `/` y `/contacto`. Es un script de terceros que el repositorio no declara.
- Hay 9 fotos distintas de Unsplash, no 8: `photo-1708221235482` solo aparece en la galería.
- Cloudflare Pages sirve URL limpias: los enlaces `*.html` cuestan una redirección `308` extra por navegación.
- El inicio pidió las fuentes de texto por URL `/l/font?kit=` (130 684 B); las otras páginas, por `/s/` (102 664 B). Se midieron ambas tal como se observaron.
- Playwright no informa bytes con las herramientas permitidas; por eso el peso se midió con `curl`.

## No se pudo verificar

- **INP:** Lighthouse no lo mide; queda pedido en «Evidencia del desarrollador», desde el panel de Web Analytics que ya está activo.
- **Imágenes diferidas:** para cargarlas hay que desplazar la página, y eso requiere herramientas que interactúan con ella. Su peso individual está en la tabla 1.5.
- **Si Cloudflare Pages ejecuta un comando de compilación:** el CSS coincide, pero eso no lo distingue.

## Decisiones tomadas

- Dominio canónico `https://nataliamartinez.cl`, por indicación del desarrollador (2026-12-10). Cierra la mitad de la decisión pendiente de RDA-003; la otra mitad la responde la medición: `www` y `http` redirigen, `pages.dev` no.
- Se cerró el navegador entre páginas para que cada medición parta sin caché. La primera medición de galería, hecha con caché, se descartó.

## Pendientes y riesgos

- **Propuesta:** autoalojar un subconjunto de Material Symbols con solo los íconos usados, o reemplazarlos por SVG en línea. Requiere consulta, porque cambia un recurso de terceros.
- **Propuesta:** decidir si `natalia-martinez.pages.dev` debe redirigir al canónico, porque hoy duplica el contenido.
- **Propuesta:** enlazar a URL limpias o aceptar el `308`. Choca con AGENTS.md §9.7 (`galeria.html`), así que necesita una decisión del desarrollador.
- Riesgo: Lighthouse se corrió una vez por página y avisó que la CPU es lenta en 4 de las 5 corridas. Para comparar, repetir en el mismo equipo y con el mismo comando.

## Revisión

- **Resultado frente al objetivo:** cumplido. Las cinco páginas tienen cifras con fecha y fuente; solo falta el INP de campo.
- **Qué aprendimos:** el mayor problema de rendimiento no son las imágenes sino la fuente de íconos. La plataforma, además, agrega scripts que no están en el repositorio.
- **Qué cambia para lo que sigue:** la 01-04 tiene ahora los pesos y los estados de cada imagen. La Épica 02 debería revisar su fila de Web Analytics. Se agregan las tres propuestas a `registro-pendientes.md`.

## Commit sugerido

`Épica 01 - Iteración 01-02: crea la línea base de producción de las cinco páginas con peticiones, pesos, consola, imágenes y Lighthouse móvil, y fija el dominio canónico`

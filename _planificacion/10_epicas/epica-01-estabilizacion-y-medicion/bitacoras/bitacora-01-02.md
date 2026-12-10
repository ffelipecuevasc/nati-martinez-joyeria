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
- **Consola:** 1 error por página, siempre `ERR_BLOCKED_BY_CLIENT` en `static.cloudflareinsights.com/beacon.min.js`, y 0 advertencias. **No es un defecto del sitio:** lo causa el filtro `--allowed-origins` de Playwright MCP, que bloquea el script de Cloudflare Web Analytics. Un visitante normal no ve ese error, y el sitio no genera errores propios.
- **Redirecciones (`curl -w '%{http_code} %{redirect_url}'`):** `www` → 301 al canónico; `http://` → 301; `natalia-martinez.pages.dev` → 200 sin redirigir; `galeria.html` → 308 a `/galeria`.
- **Bytes:** `curl` con `Accept-Encoding: br, gzip` y sin descomprimir (`tailwind.css` llega en 7 159 B con `br`, frente a 31 747 B sin comprimir). Las imágenes se pidieron con el `Accept` de Chrome, porque Unsplash cambia de formato (AVIF) según esa cabecera.
- **CSS:** `sha1sum` del archivo de producción y del repositorio, ambos `6ac0f8090b49…` y 31 747 B.
- **Imágenes:** `grep -noE` sobre `*.html` → 18 URL; las 18 responden `200`.
- **Lighthouse 12.8.2:** primero una corrida por página (18:01–18:03 UTC, advertencia de CPU en 4 de 5). A pedido del desarrollador, después **3 corridas por página** (19:01–19:05 UTC, 15 con `exit=0`, advertencia de CPU en 0 de 15). Medianas: puntaje 70 / 73 / 73 / 73 / 74 y LCP 10,0 / 10,0 / 9,3 / 9,0 / 8,8 s (inicio → contacto). El CLS mediano es 0,000 en todas. Los rangos están en la tabla 1.6 de la línea base.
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

- **INP: sin datos.** Lighthouse no lo mide y el desarrollador no tiene la cifra. No se estima.
- **Imágenes diferidas:** para cargarlas hay que desplazar la página, y eso requiere herramientas que interactúan con ella. Su peso individual está en la tabla 1.5.
- **Si Cloudflare Pages ejecuta un comando de compilación:** el CSS coincide, pero eso no lo distingue.

## Decisiones tomadas

- Dominio canónico `https://nataliamartinez.cl`, por indicación del desarrollador (2026-12-10). Cierra la mitad de la decisión pendiente de RDA-003; la otra mitad la responde la medición: `www` y `http` redirigen, `pages.dev` no.
- Se cerró el navegador entre páginas para que cada medición parta sin caché. La primera medición de galería, hecha con caché, se descartó.
- Decisiones del desarrollador al revisar (2026-12-10):
  - `pages.dev` no redirige por ahora; se trata en la Épica 02.
  - Los enlaces internos siguen con `.html` (AGENTS.md §9.7 no cambia), y `canonical` y `og:url` de la 01-03 usan la URL limpia que sirve Cloudflare.
  - Se reduce Material Symbols en una iteración nueva de la Épica 01, cuyo archivo aún no existe.
- La cifra base de Lighthouse es la mediana de 3 corridas.

## Pendientes y riesgos

- La iteración para reducir Material Symbols está por crearse, cuando el desarrollador apruebe su ubicación y alcance.
- `AGENTS.md` §1 aún dice que el canónico es PENDIENTE_DESARROLLADOR: está propuesto en `propuestas-documentos-protegidos.md` (P-003).
- Riesgo: los rangos de Lighthouse del inicio y el contacto son amplios. Para comparar, usa la mediana de 3 corridas con el mismo comando y en el mismo equipo.

## Revisión

- **Resultado frente al objetivo:** cumplido. Las cinco páginas tienen cifras con fecha y fuente; solo falta el INP de campo.
- **Qué aprendimos:** el mayor problema de rendimiento no son las imágenes sino la fuente de íconos. La plataforma, además, agrega scripts que no están en el repositorio.
- **Qué cambia para lo que sigue:**
  - La 01-04 tiene los pesos y los estados de cada imagen.
  - La 01-03 usa URL limpias en `canonical` y `og:url`.
  - La Épica 02 pasa de activar Web Analytics a versionarlo y documentarlo.
  - Entra una iteración nueva para reducir Material Symbols, antes de la Épica 04.

## Commit sugerido

`Épica 01 - Iteración 01-02: crea la línea base de producción con medianas de Lighthouse móvil, registra decisiones de dominio y URL limpias, y actualiza la Épica 02 por Web Analytics`

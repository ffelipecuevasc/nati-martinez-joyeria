# Bitácora 02-01 · Inventario de la configuración actual de Cloudflare Pages

- **Fecha:** 2026-12-11
- **Agente:** Claude Code · Claude Opus 5.5
- **Rama:** iteracion/02-01-inventario-cloudflare-pages
- **Estado final:** En revisión

## Resumen

Se midió con `curl` todo lo que Cloudflare hace hoy por el sitio (rutas, cabeceras, redirecciones, scripts inyectados y archivos publicados) y se cruzó con los datos del panel que entregó el desarrollador. Resultado: Pages publica la **raíz completa** del repositorio, incluidos los documentos internos; una ruta inexistente devuelve `200` con el inicio; el *beacon* es del proyecto de Pages y desaparecerá al migrar; Always Use HTTPS, la regla `www`, el caché de 4 h y la ofuscación de correos son de la zona. Sin cambios de código ni de configuración.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `_planificacion/10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-01.md` | Nuevo: inventario y lista «reproducir / cambiar / descartar» |
| `_planificacion/10_epicas/epica-02-migracion-a-workers/iteracion-02-01-inventario-cloudflare-pages.md` | Estado `En revisión`, respuestas del panel y criterios cerrados con su evidencia |
| `_planificacion/00_producto/registro-pendientes.md` | 02-01 `En revisión` con enlace a la bitácora, fila del backlog, decisión del directorio de salida retirada e historial |

## Inventario de Cloudflare Pages

Mediciones con `curl` (Git Bash) sobre `https://nataliamartinez.cl`: 2026-12-10 22:49–22:53 y repetidas el 2026-12-11 09:40–09:41 con los mismos resultados. Commit desplegado: `33b9a22`. Panel: capturas del desarrollador del 2026-12-10 (22:59–23:07) y del 2026-12-11.

**Tabla 1 · Compilación (panel, Pages → natalia-martinez → Settings)**

| Campo | Valor |
| :---- | :---- |
| Comando / directorio de salida / directorio raíz | `pnpm run build` / vacío / vacío: se publica la raíz del repositorio |
| Variables de texto | `NODE_VERS…` = `22.13.0`, `PNPM_VERS…` = `11.5.0` (nombre truncado en el panel; se asumen `NODE_VERSION` y `PNPM_VERSION`) |
| Build system / caché de build | Versión 3 / desactivada |
| Rama y despliegue | `main`, automático; sin deploy hooks, bindings ni Functions |
| Runtime | Compatibility date 2026-09-20, sin flags, placement Default, fail open |
| Web Analytics | Activado desde el proyecto de Pages; la zona no lo activa por separado |
| Dominios del proyecto | `nataliamartinez.cl` y `www.nataliamartinez.cl`, activos y con SSL |

**Tabla 2 · Rutas**

| Ruta | Código | Destino o contenido |
| :--- | :----- | :------------------ |
| `/`, `/galeria`, `/taller`, `/clases`, `/contacto` | `200` | `text/html` (25 170, 14 890, 17 441, 22 479 y 11 453 B) |
| `/galeria.html`, `/taller.html`, `/clases.html`, `/contacto.html` | `308` | URL limpia (`/galeria`, etc.) |
| `/index.html` | `308` | `/` |
| `/galeria/` | `308` | `/galeria` |
| `/no-existe` | `200` | HTML del inicio (mismo `<title>` y 25 170 B; el `diff` solo difiere en la clave aleatoria de la ofuscación del correo) |
| `/static/no-existe.css` | `200` | El mismo HTML del inicio, con `text/html` |

**Tabla 3 · Cabeceras (`curl -sI`)**

| Recurso | `content-type` | `cache-control` | `etag` | `cf-cache-status` |
| :------ | :------------- | :-------------- | :----- | :---------------- |
| `/` | `text/html; charset=utf-8` | `public, max-age=0, must-revalidate` | — | `DYNAMIC` |
| `tailwind.css` | `text/css; charset=utf-8` | `public, max-age=14400, must-revalidate` | débil `W/"2600dd5f…"` | `REVALIDATED` |
| `index.js` | `application/javascript` | igual que el CSS | débil | `REVALIDATED` |
| `favicon.svg` | `image/svg+xml` | igual que el CSS | débil | `REVALIDATED` |
| `og-imagen.jpg` | `image/jpeg` | igual que el CSS | fuerte | `REVALIDATED` |

- En los cinco: `x-content-type-options: nosniff`, `referrer-policy: strict-origin-when-cross-origin`, `Access-Control-Allow-Origin: *`. Sin `strict-transport-security`, `content-security-policy` ni `permissions-policy`.
- Solo en el HTML: `Link: <https://fonts.googleapis.com>; rel="preconnect"` (no incluye `fonts.gstatic.com`, que el HTML sí tiene en un `<link rel="preconnect">`).
- En `pages.dev` las mismas cabeceras de seguridad y `Link`, pero los recursos van con `max-age=0` y `etag` fuerte: el `max-age=14400` es el Browser Cache TTL de 4 h de la zona (panel).

**Tabla 4 · Dominios y redirecciones (`-L -w '%{num_redirects}'`)**

| URL | Primer salto | Final | Saltos | Frente a línea base §1.1 |
| :-- | :----------- | :---- | :----- | :----------------------- |
| `https://www.nataliamartinez.cl/` | `301` → `https://nataliamartinez.cl/` | `200` | 1 | Igual |
| `http://nataliamartinez.cl/` | `301` → `https://nataliamartinez.cl/` | `200` | 1 | Igual |
| `https://natalia-martinez.pages.dev/` | — | `200` | 0 | Igual (no redirige) |
| `http://www.nataliamartinez.cl/` | `301` → `https://www.nataliamartinez.cl/` | `200` en el canónico | 2 | Nuevo: Always Use HTTPS actúa primero y la regla `www` solo coincide con `https://` |
| `https://www.nataliamartinez.cl/galeria.html` | `301` → `https://nataliamartinez.cl/galeria.html` | `200` en `/galeria` | 2 | Nuevo: la regla de la zona conserva `.html` y luego Pages responde `308` |
| `https://www.nataliamartinez.cl/clases?x=1` | `301` → `https://nataliamartinez.cl/clases?x=1` | `200` | 1 | Nuevo: conserva la ruta y la query |
| `http://natalia-martinez.pages.dev/` | `301` → `https://…pages.dev/` | `200` | 1 | Nuevo |

Origen (panel): Always Use HTTPS activo en la zona; una sola Redirect Rule, «Redirect from WWW to root» (`https://www.*` → `https://${1}`, `301`, conserva la query). Sin otras reglas de zona (URL Rewrite, Configuration, Origin, Transform, Cache ni Compression). HSTS deshabilitado.

**Tabla 5 · Archivos internos publicados**

| Ruta | Código | Tipo | Bytes |
| :--- | :----- | :--- | :---- |
| `/AGENTS.md` | `200` | `text/markdown` | 23 768 |
| `/README.md` | `200` | `text/markdown` | 5 184 |
| `/package.json` | `200` | `application/json` | 650 |
| `/_planificacion/README.md` | `200` | `text/markdown` | 22 761 |
| `/.claude/settings.json` | `200` | `application/json` | 10 089 |
| `/.mcp.json` | `200` | `application/json` | 445 |
| `/static/css/input/styles.css` | `200` | `text/css` | 15 787 |

Ninguno tiene secretos (se conocen desde el repositorio), pero exponen el trabajo interno. Coincide con el directorio de salida vacío.

**Tabla 6 · Lo que Cloudflare inserta en el HTML (`diff` publicado contra repositorio)**

| Inserción | Dónde | Páginas | De dónde viene |
| :-------- | :---- | :------ | :------------- |
| *Beacon* (`static.cloudflareinsights.com/beacon.min.js`, comentario «Cloudflare Pages Analytics») | Justo antes de `</body>` | Las cinco; también en `pages.dev` | Proyecto de Pages |
| `/cdn-cgi/scripts/…/email-decode.min.js` | Justo antes de `<script type="module" src="./static/js/index.js">` | `/` y `/contacto` | Zona (Scrape Shield); no aparece en `pages.dev` |
| Enlace `mailto:` reescrito a `/cdn-cgi/l/email-protection#…` y texto `[email protected]` | El enlace del correo | `/` y `/contacto` | Zona (Scrape Shield) |

Fuera de esas líneas, el HTML publicado es idéntico al del repositorio en las cinco páginas.

## Reproducir, cambiar o descartar

| # | Comportamiento actual | Acción | Iteración |
| :- | :-------------------- | :----- | :-------- |
| 1 | URL limpias `200` | Reproducir (`html_handling`) | 02-03, se verifica en 02-05 |
| 2 | `*.html` → `308` a la URL limpia | Reproducir; si Workers usa otro código, se registra y decide el desarrollador | 02-03, 02-05 |
| 3 | `/index.html` → `308` a `/` | Reproducir | 02-03, 02-05 |
| 4 | Barra final `/galeria/` → `308` a `/galeria` | Reproducir | 02-03, 02-05 |
| 5 | Ruta inexistente → `200` con el inicio, también para `/static/*.css` | Cambiar (recomendado: un `404` real con `none` o `404-page`; `single-page-application` lo reproduciría). Decide el desarrollador | 02-03 |
| 6 | `x-content-type-options: nosniff` | Reproducir; medir si Workers la envía y, si no, `_headers` con consulta | 02-03 |
| 7 | `referrer-policy: strict-origin-when-cross-origin` | Reproducir, igual que la 6 | 02-03 |
| 8 | `Access-Control-Allow-Origin: *` | Descartar si Workers no la envía: ningún otro origen consume estos recursos. Decide el desarrollador | 02-03 |
| 9 | Sin HSTS | Solo se registra; sin cambio mientras el desarrollador no lo decida | 02-05 (comprobar que sigue igual) |
| 10 | `max-age=14400` en recursos (Browser Cache TTL de la zona) y `max-age=0` en el HTML | Reproducir; comprobar que la zona lo aplica a las respuestas del Worker | 02-03 (HTML), 02-05 (recursos) |
| 11 | Regla `www` → canónico (zona), con ruta y query | Reproducir sin duplicarla en el Worker; `www` debe seguir con un registro proxied | 02-05 |
| 12 | Always Use HTTPS (zona) | Reproducir; comprobar que sigue activo | 02-05 |
| 13 | `http://www` y `https://www…/*.html`: 2 saltos | Reproducir como está; reducir a un salto solo si el desarrollador lo decide | 02-05 |
| 14 | `pages.dev` sirve el sitio con `200` | Cambiar según la decisión pendiente | 02-05 |
| 15 | Siete documentos internos con `200` | Descartar: publicar solo `public/` | 02-02; se verifica en 02-03 y 02-05 |
| 16 | *Beacon* inyectado por el proyecto de Pages | Cambiar el mecanismo: desaparece al dejar Pages | 02-04, 02-05 |
| 17 | `email-decode` y correo ofuscado (zona) | Reproducir; comprobar que sigue en `/` y `/contacto` | 02-05 |
| 18 | Cabecera `Link` de preconnect a `fonts.googleapis.com` (origen no identificado) | Descartar: el HTML ya tiene sus `<link rel="preconnect">`; registrar si desaparece | 02-03, 02-05 |
| 19 | Pages ejecuta `pnpm run build` y publica la raíz; el CSS compilado además se versiona (RDA-003) | Cambiar: salida en `public/` y salida de la compilación dentro de `public/`; si el despliegue compila o usa el CSS versionado se decide con el mecanismo | 02-02, 02-05 |
| 20 | Node `22.13.0` y pnpm `11.5.0` en el build de Pages | Reproducir si se elige Workers Builds | 02-05 |
| 21 | Dominios del proyecto: apex y `www` | Cambiar: decidir si ambos pasan al Worker como `custom_domain` o si `www` queda solo con su registro DNS | 02-05 |

## Verificación

- Script de `curl` en el directorio temporal de la sesión (fuera del repositorio): códigos, destinos, saltos, cabeceras, conteo de `cloudflareinsights`, `email-decode` y `__cf_email__`, y `diff` del HTML publicado contra el repositorio. Resultados en las tablas 2 a 6.
- Sin cambios en HTML, CSS ni JS: no aplica `pnpm run build` ni la revisión a 390, 768 y 1440 px.

## Criterios de aceptación

- [x] Códigos de las cinco páginas, sus `.html`, `/index.html`, la barra final y dos rutas inexistentes (tabla 2).
- [x] Cabeceras de los cinco recursos (tabla 3).
- [x] `www`, `http://` y `pages.dev` comparados con §1.1: iguales; dos cadenas nuevas de 2 saltos explicadas (tabla 4).
- [x] Siete archivos internos: `200` (tabla 5).
- [x] Ubicación del *beacon* y de `email-decode` (tabla 6).
- [x] Datos del panel en «Evidencia del desarrollador» (tabla 1 y tabla 4).
- [x] Lista «reproducir / cambiar / descartar» (21 líneas).

## Diferencias entre lo planificado y lo encontrado

- Las mediciones del 2026-12-10 no quedaron escritas en un archivo; se repitieron el 2026-12-11 antes de escribir las tablas y coincidieron.
- La iteración suponía que el *beacon* podía venir de la zona: viene del proyecto de Pages, por lo que la 02-04 pasa de opcional a necesaria antes del cambio de DNS.
- `www` también está como dominio del proyecto de Pages, no solo como regla de la zona.

## No se pudo verificar

- El origen de la cabecera `Link`: aparece también en `pages.dev`, así que no la pone la zona; el panel no muestra reglas de cabeceras. Hipótesis sin confirmar: Pages la genera a partir del primer `<link rel="preconnect">` del HTML.
- El nombre completo de las variables `NODE_VERS…` y `PNPM_VERS…`, truncado en el panel.
- Si Always Use HTTPS, la regla `www`, el Browser Cache TTL y la ofuscación de correos seguirán aplicándose a las respuestas del Worker: se espera que sí mientras el dominio siga proxied, pero se comprueba en la 02-05.

## Decisiones tomadas

- Ninguna estructural. El agente recomienda (sin aplicar) un `404` real para rutas inexistentes y descartar `Access-Control-Allow-Origin: *`; decide el desarrollador.

## Pendientes y riesgos

- **Hueco en Web Analytics:** al quitar el dominio de Pages, el *beacon* deja de inyectarse; sin los pasos de la 02-04, no habrá registro desde el cambio.
- **`www` sin registro:** si al quitar `www` del proyecto de Pages se borra su registro DNS, la regla de la zona deja de actuar y `www` deja de responder.
- **Continuidad de la 02-02:** con el directorio de salida vacío, fusionar la 02-02 sin cambiarlo a `public` deja la portada en `404`.

## Revisión

- **Resultado frente al objetivo:** cumplido. Cada comportamiento de Pages y de la zona queda medido, con su origen confirmado en el panel, salvo la cabecera `Link`.
- **Qué aprendimos:** varias conductas que parecían de Pages son de la zona (HTTPS, `www`, caché de 4 h, ofuscación) y sobreviven al cambio de hosting; las que son del proyecto (*beacon*, URL limpias, cabeceras de seguridad, la respuesta `200` a lo inexistente) hay que reproducirlas o decidirlas a propósito.
- **Qué cambia para lo que sigue:** propuestas de ajuste para las 02-02 a 02-05 entregadas en el chat al desarrollador (*beacon*, `404`, cobertura de redirecciones, salida en `public/` y reglas de zona); no se editaron esas iteraciones.

## Commit sugerido

`Épica 02 - Iteración 02-01: inventario de Pages con curl y datos del panel; lista reproducir/cambiar/descartar y la iteración pasa a En revisión`

# Bitácora 02-02 · Sitio publicable en la carpeta `public/` (verificación en producción)

- **Fecha:** 2026-12-11
- **Agente:** Claude Code · Claude Sonnet 5.5
- **Rama:** main (solo observación; `main` en `c1e6abf`)
- **Estado final:** En revisión (la iteración no se marca `Terminada`, ver «Resultado»)

## Resumen

El desarrollador fusionó a `main` con el directorio de salida de Pages en `public` y el despliegue salió exitoso. Se midió `https://nataliamartinez.cl` con `curl` y Playwright entre las 16:14 y las 16:18 UTC. Pasan las páginas, los recursos, el SHA-256 del CSS, el *beacon*, `email-decode`, las redirecciones, las rutas inexistentes, las cabeceras y la consola. **Falla** la comprobación de los documentos internos: seis de los siete siguen respondiendo su contenido real en el dominio, desde una copia en caché que lleva `Age` de unas 14 h 25 min; el despliegue nuevo, medido sin esa caché, devuelve el inicio. El séptimo, `/static/css/input/styles.css`, sigue real por diseño (RDA-010). No se hizo ni se propone ningún cambio en Cloudflare.

## Verificación

Todas las mediciones son solo lectura (`curl` y Playwright MCP sin `filename`, solo contra `nataliamartinez.cl`; `pages.dev` solo con `curl`).

**1. Páginas** (`content-type: text/html; charset=utf-8` en las cinco)

| URL | Código | Bytes | Bitácora 02-01 |
| :-- | :----- | :---- | :------------- |
| `/` | `200` | 25 170 | 25 170 |
| `/galeria` | `200` | 14 890 | 14 890 |
| `/taller` | `200` | 17 441 | 17 441 |
| `/clases` | `200` | 22 479 | 22 479 |
| `/contacto` | `200` | 11 453 | 11 453 |

**2. Recursos:** todos `200`. `tailwind.css` `text/css` 31 886 B; `index.js` `application/javascript` 1 101 B; `favicon.svg` `image/svg+xml` 1 418 B; `og-imagen.jpg` `image/jpeg` 206 677 B; los 8 módulos de `static/js/` `application/javascript` (702 a 2 628 B).

**3. CSS publicado:** SHA-256 `e681b79f89c286cb42d671d53481dd377e4e36dfb7c4e213fe8ed51f1fbc3cc6`, 31 886 B. Igual al del repositorio y al de la bitácora 02-02.

**4. Documentos internos** (marcador propio de cada archivo, comprobado también en el archivo local; «inicio» = el `<title>` del inicio está en el cuerpo)

| Ruta | Dominio tal cual | Dominio con `?cb=` distinto | `pages.dev` |
| :--- | :--------------- | :-------------------------- | :---------- |
| `/AGENTS.md` | `200` `text/markdown` 23 768 B, **contenido real**, `Age` 51 940 | `200` `text/html` 25 170 B, inicio | `200` `text/html` 24 930 B, inicio |
| `/README.md` | `200` `text/markdown` 5 184 B, **real**, `Age` 51 941 | inicio | inicio |
| `/package.json` | `200` `application/json` 650 B, **real**, `Age` 51 942 | inicio | inicio |
| `/_planificacion/README.md` | `200` `text/markdown` 22 761 B, **real**, `Age` 51 943 | inicio | inicio |
| `/.claude/settings.json` | `200` `application/json` 10 089 B, **real**, `Age` 51 944 | inicio | inicio |
| `/.mcp.json` | `200` `application/json` 445 B, **real**, `Age` 51 945 | inicio | inicio |
| `/static/css/input/styles.css` | `200` `text/css` 15 787 B, real | real | real |

- Las seis copias del dominio llevan `Cache-Control: public, s-maxage=604800` y `Age`. Con `?cb=` o en `pages.dev` no llevan `Age` y devuelven el inicio (`max-age=0, must-revalidate`). Las rutas inexistentes (`/no-existe`) responden el inicio en ambos.
- `cf-cache-status` dice `DYNAMIC` aunque haya `Age`, así que ese campo no sirve para distinguir estas copias.
- **Hora de las copias:** `Age` 51 906 a las 16:14:53 UTC equivale a las 01:49:47 UTC del 2026-12-11, es decir, las 22:49 del 2026-12-10 en Chile. Coincide al minuto con mis mediciones de la 02-01 (22:49 a 22:53, [bitácora 02-01](bitacora-02-01.md)). Es una coincidencia observada, no una causa confirmada.
- **Estimación de vencimiento** (supone que se respeta `s-maxage` y que nada cambia): 604 800 − 51 940 = 552 860 s, hacia las 01:50 UTC del 2026-12-18 (22:50 del 17 en Chile).

**5. *Beacon* y correo ofuscado:** `cloudflareinsights` presente una vez en las cinco páginas; `email-decode` y `cdn-cgi/l/email-protection` en `/` y `/contacto` y ausentes en las otras tres. Igual que la tabla 6 de la bitácora 02-01.

**6. HTML publicado frente al repositorio** (`diff --strip-trailing-cr`, porque el repositorio tiene CRLF y producción LF): 7, 2, 2, 2 y 10 líneas distintas en inicio, galería, taller, clases y contacto. Solo difieren la etiqueta `<script>` de `email-decode`, el comentario y *beacon* antes de `</body>` y el correo ofuscado, como en la 02-01.

**7. Redirecciones** (idénticas a las tablas 2 y 4 de la bitácora 02-01): los 4 `.html` → `308` a la URL limpia; `/index.html` → `308` a `/`; `/galeria/` → `308` a `/galeria`; `https://www…/` → `301` al canónico (1 salto); `http://nataliamartinez.cl/` → `301` (1 salto); `http://www…/` → 2 saltos; `https://www…/galeria.html` → 2 saltos y final `/galeria`; `https://www…/clases?x=1` → `301` conservando la query; `pages.dev` → `200` sin redirigir; `http://pages.dev` → `301` a HTTPS.

**8. Rutas inexistentes:** `/no-existe` y `/static/no-existe.css` → `200`, `text/html`, 25 170 B, con el inicio. Igual que la 02-01.

**9. Cabeceras:** `/` con `text/html; charset=utf-8`, `max-age=0, must-revalidate`, `nosniff`, `referrer-policy`, `Access-Control-Allow-Origin: *` y `Link` de *preconnect*; recursos con `max-age=14400, must-revalidate` y `ETag`. `tailwind.css` conserva el `ETag` débil `W/"2600dd5f…"` de la 02-01. Sin cambios.

**10. Consola (Playwright, solo producción):** 5 páginas cargadas; 5 mensajes `error`, todos `Failed to load resource: net::ERR_BLOCKED_BY_CLIENT` de `static.cloudflareinsights.com/beacon.min.js`, bloqueado por el filtro `--allowed-origins`. 0 advertencias y ningún otro error. Todas las peticiones a `nataliamartinez.cl` del listado, `200`.

## Criterios de aceptación

- [x] Las cinco URL limpias responden `200` (sección 1).
- [x] Los `.html` siguen respondiendo `308` a la URL limpia (sección 7).
- [x] El `tailwind.css` publicado tiene el mismo SHA-256 que el repositorio (sección 3).
- [ ] Los documentos internos ya no devuelven su contenido real en `nataliamartinez.cl` (agregado por el desarrollador): **no se cumple**, 6 de 7 en el dominio (sección 4).

## Diferencias entre lo planificado y lo encontrado

- **Siete documentos:** el plan de despliegue de la bitácora 02-02 daba por hecho que los siete dejaban de ser reales. `/static/css/input/styles.css` está dentro de `public/` y sigue publicado por diseño: RDA-010 («Consecuencias») y «Fuera de alcance» de la iteración. Quedaban seis por comprobar.
- **Comparación del HTML:** requiere ignorar CRLF; sin eso daba cientos de líneas distintas.

## No se pudo verificar

- Por qué existen las seis copias: la coincidencia de hora con la 02-01 apunta a mis peticiones, pero no lo confirmé.
- Si hay otras rutas con copias antiguas: solo se midieron las siete de la lista. Las páginas y los recursos no traen `Age` y devuelven lo esperado.
- La fecha de vencimiento de las copias, que es una estimación.

## Pendientes y riesgos

- **Seis archivos internos legibles en el dominio de producción** hasta que venzan las copias. Son los mismos archivos que ya se publicaban antes de la migración, y la 02-01 no encontró secretos; el desarrollador decide qué hacer con ellos.
- **02-05:** la verificación de documentos internos del dominio debe medir con y sin parámetro distinto y leer `Age`, porque una respuesta con copia antigua oculta lo que sirve el origen.
- La 02-03 depende de esta iteración y no puede empezar mientras no esté `Terminada`.

## Despliegue

Ya publicado por el desarrollador (a) directorio de salida en `public`, (b) merge a `main`, (c) `/` en `200`. No se usó el «Rollback» del paso (d): la portada y las cinco páginas responden `200`.

## Revisión

- **Resultado frente al objetivo:** el sitio quedó publicado desde `public/` y funciona igual que antes (páginas, recursos, redirecciones, cabeceras, CSS idéntico). Lo que aún no se logra en el dominio es dejar de servir los documentos internos.
- **Qué aprendimos:** (1) una copia en caché del dominio puede contradecir al despliegue, y la medición correcta compara el dominio con y sin parámetro y con `pages.dev`; (2) mis propias mediciones de la 02-01 pudieron dejar objetos en caché, así que conviene medir con parámetro desde el principio; (3) el plan daba por válido «los siete documentos» sin comprobar que uno seguía dentro de `public/`.
- **Qué cambia para lo que sigue:** la 02-02 se queda `En revisión` hasta que el desarrollador decida cómo cerrar este punto; la 02-03 espera.

## Commit sugerido

`Épica 02 - Iteración 02-02: agrega *.stackdump al .gitignore y registra la verificación en producción; seis documentos internos siguen en caché y la iteración queda En revisión`

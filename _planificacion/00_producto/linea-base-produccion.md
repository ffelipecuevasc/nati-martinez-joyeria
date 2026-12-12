# Línea base de producción

Cifras reales de producción contra las que se compara toda corrección u optimización posterior. Cada cifra lleva su fecha de medición y su fuente, y **nunca datos personales**: solo conteos, tamaños, tiempos, fechas y estados.

- **Medida el:** 2026-12-10, en la iteración 01-02.
- **Fuentes:** Playwright MCP 0.0.86 (`browser_network_requests` y `browser_console_messages`, sesión `--isolated`, 390 × 844, navegador cerrado entre páginas, sin desplazar la página); `curl` desde Git Bash con `Accept-Encoding: br, gzip` y, para las imágenes, el `Accept` de Chrome (bytes del cuerpo recibido, sin cabeceras); Lighthouse 12.8.2 vía `pnpm dlx`, perfil móvil por defecto (412 px, `simulate`, RTT 150 ms, 1,6 Mbps, CPU ×4), Chrome `--headless=new`, en el equipo del desarrollador.
- **URL medida:** el canónico `https://nataliamartinez.cl` (decidido por el desarrollador el 2026-12-10).

## 1. Área medida

### 1.1 Dominios y redirecciones (`curl`, 2026-12-10)

| URL pedida | Respuesta | Destino |
| :--------- | :-------- | :------ |
| `https://nataliamartinez.cl/` | 200 | — |
| `https://www.nataliamartinez.cl/` | 301 | `https://nataliamartinez.cl/` |
| `http://nataliamartinez.cl/` | 301 | `https://nataliamartinez.cl/` |
| `https://natalia-martinez.pages.dev/` | 200 | No redirige: sirve el sitio completo en su propio dominio |
| `https://nataliamartinez.cl/galeria.html` | 308 | `https://nataliamartinez.cl/galeria` (Cloudflare Pages quita `.html`) |

**Actualización 2026-12-12 (Worker, 02-05, `curl --resolve` a 104.21.6.9):** `/` → `200`; `www` → `301` `https://nataliamartinez.cl/`; `http://` → `301` `https://nataliamartinez.cl/`; `natalia-martinez.pages.dev` → no existe (NXDOMAIN); `natalia-martinez.felipe-cuevas.workers.dev` → `404`; los cinco `.html` y `/galeria/` → `308` a la URL limpia (`public/_redirects`); ruta inexistente → `404` sin cuerpo; `/index` y `/index/` → `307`; `/galeria.html/` y `/Galeria` → `404`. Recursos con `Cache-Control: public, max-age=0, must-revalidate` (antes `max-age=14400`). Detalle en la [bitácora 02-05](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-05.md).

### 1.2 Peticiones y peso transferido por página (carga inicial a 390 px, 2026-12-10)

Peticiones: Playwright, incluida la petición bloqueada al *beacon* de Cloudflare. Bytes: suma con `curl` de los recursos que pidió el navegador, en bytes del cuerpo comprimido. No incluye las imágenes diferidas (`lazy`) que solo se piden al desplazarse ni el *beacon*.

| Página | Peticiones | HTML | CSS (Tailwind + Google Fonts) | JavaScript | Fuentes (`woff2`) | Imágenes | Otros (favicon) | Total |
| :----- | ---------: | ---: | ----------------------------: | ---------: | ----------------: | -------: | --------------: | ----: |
| `/` | 28 | 5 774 | 8 525 | 6 597 ¹ | 1 277 644 | 439 408 (7) | 583 | 1 738 531 |
| `/galeria` | 22 | 3 541 | 8 525 | 5 986 | 1 249 624 | 455 067 (3) | 583 | 1 723 326 |
| `/taller` | 22 | 4 562 | 8 525 | 5 986 | 1 249 624 | 134 504 (3) | 583 | 1 403 784 |
| `/clases` | 20 | 4 913 | 8 525 | 5 986 | 1 249 624 | 25 550 (1) | 583 | 1 295 181 |
| `/contacto` | 21 | 3 306 | 8 525 | 6 597 ¹ | 1 249 624 | 61 085 (1) | 583 | 1 329 720 |

¹ Incluye `cdn-cgi/.../email-decode.min.js` (611 B), que Cloudflare inyecta por la ofuscación de correos.

Detalle común a las cinco páginas:

| Recurso | Bytes transferidos |
| :------ | -----------------: |
| `tailwind.css` (br) | 7 159 |
| CSS de Google Fonts (texto + Material Symbols) | 948 + 418 |
| 9 módulos JS propios (br) | 5 986 |
| **Material Symbols Outlined (`woff2`)** | **1 146 960** |
| Playfair Display + Cinzel + Montserrat (`woff2`, `/s/`) | 102 664 |
| Las mismas tres fuentes en el inicio (URL `/l/font?kit=`, cuatro archivos) | 130 684 |

Solo la fuente de íconos (Material Symbols) representa entre el 66 % (inicio) y el 89 % (clases) del peso total de cada página.

> **Medición local posterior a la 01-06 (2026-12-10, sin publicar):** con `icon_names`, Material Symbols pesa 2 684 B y el total de `woff2` queda en 105 348 B por página (143 752 B en el inicio). Las cifras de producción de esta sección se actualizan cuando se mida tras el despliegue. Detalle en [bitacora-01-06.md](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-06.md).

### 1.3 Consola (Playwright, nivel `warning`, 2026-12-10)

| Página | Errores | Advertencias | Tipo |
| :----- | ------: | -----------: | :--- |
| Las cinco | 1 | 0 | `net::ERR_BLOCKED_BY_CLIENT` en `https://static.cloudflareinsights.com/beacon.min.js` |

**Ese error no es un defecto del sitio.** Lo causa el filtro `--allowed-origins` de Playwright MCP, que bloquea el script de Cloudflare Web Analytics (`static.cloudflareinsights.com` no está entre los orígenes permitidos). Un visitante normal no ve ese error. El sitio, por su parte, no genera errores ni advertencias en la consola. Producción inyecta ese script desde Cloudflare; el repositorio no lo incluye. Con Lighthouse, que no usa ese filtro, el script se descarga normalmente.

### 1.4 CSS publicado frente al repositorio (`curl` + `sha1sum`, 2026-12-10)

| Archivo | Bytes sin comprimir | SHA-1 (12 primeros) |
| :------ | ------------------: | :------------------ |
| `static/css/output/tailwind.css` del repositorio (`main`, `0a9cd49`) | 31 747 | `6ac0f8090b49` |
| `https://nataliamartinez.cl/static/css/output/tailwind.css` | 31 747 | `6ac0f8090b49` |

Son idénticos. Cloudflare publica el archivo versionado; con esta medición no se puede saber si además ejecuta un comando de compilación.

### 1.5 Imágenes remotas (`curl`, sin `Accept`, 2026-12-10)

| # | Archivo:línea | Imagen | Ancho pedido | HTTP | Bytes (JPEG) |
| -: | :------------ | :----- | :----------- | :--- | -----------: |
| 1 | `index.html:106` | Unsplash `photo-1617038220319` | 800 | 200 | 67 805 |
| 2 | `index.html:111` | Unsplash `photo-1600003263720` | 800 | 200 | 54 804 |
| 3 | `index.html:116` | `lh3.googleusercontent.com` (`AB6AXuAnnGI_…`) | — | 200 | 25 663 |
| 4 | `index.html:156` | Unsplash `photo-1611591437281` | 800 | 200 | 41 730 |
| 5 | `index.html:172` | Unsplash `photo-1746458258667` | 800 | 200 | 194 258 |
| 6 | `index.html:187` | Unsplash `photo-1535632066927` | 800 | 200 | 210 682 |
| 7 | `index.html:220` | `lh3.googleusercontent.com` (`AB6AXuBCdfOM…`) | — | 200 | 54 153 |
| 8 | `galeria.html:144` | Unsplash `photo-1611591437281` | 1000 | 200 | 63 417 |
| 9 | `galeria.html:163` | Unsplash `photo-1746458258667` | 1000 | 200 | 287 293 |
| 10 | `galeria.html:182` | Unsplash `photo-1535632066927` | 1000 | 200 | 322 678 |
| 11 | `galeria.html:201` | Unsplash `photo-1708221235482` | 1000 | 200 | 126 163 |
| 12 | `taller.html:151` | Unsplash `photo-1659032882718` | 800 | 200 | 84 412 |
| 13 | `taller.html:174` | Unsplash `photo-1772442125267` | 800 | 200 | 127 930 |
| 14 | `taller.html:240` | Unsplash `photo-1617038220319` | 800 | 200 | 67 805 |
| 15 | `clases.html:178` | Unsplash `photo-1617038220319` | 800 | 200 | 67 805 |
| 16 | `clases.html:241` | Unsplash `photo-1772442125267` | 800 | 200 | 127 930 |
| 17 | `clases.html:304` | Unsplash `photo-1659032882718` | 800 | 200 | 84 412 |
| 18 | `contacto.html:107` | Unsplash `photo-1617038220319` | 1920 | 200 | 324 375 |

Las 18 responden `200`. Hay 9 fotos distintas de Unsplash, no 8 como estimaba la iteración, porque `photo-1708221235482` solo aparece en la galería. A un navegador con `Accept`, Unsplash le entrega AVIF, de 2 a 5 veces más liviano; los bytes de la tabla 1.2 usan AVIF. Las de `lh3` se sirven siempre en JPEG.

### 1.6 Lighthouse móvil (Lighthouse 12.8.2, 2026-12-10, solo categoría Rendimiento)

**Cifra de referencia: mediana de 3 corridas por página** (rango mín.–máx. entre corchetes). Corridas del 2026-12-10, entre 19:01 y 19:05 UTC, en el orden inicio → contacto, repetido tres veces.

| Página | Puntaje | FCP | LCP | CLS | TBT | Speed Index |
| :----- | ------: | --: | --: | --: | --: | ----------: |
| `/` | 70 [56–86] | 2,7 s [1,9–8,8] | 10,0 s [4,0–10,2] | 0,000 [0,000–0,052] | 0 ms [0–0] | 3,2 s [2,0–8,8] |
| `/galeria` | 73 [73–73] | 2,0 s [2,0–2,0] | 10,0 s [10,0–10,1] | 0,000 [0,000–0,000] | 0 ms [0–0] | 2,6 s [2,6–2,7] |
| `/taller` | 73 [73–74] | 1,9 s [1,8–2,0] | 9,3 s [9,3–9,4] | 0,000 [0,000–0,000] | 0 ms [0–0] | 2,9 s [2,9–3,0] |
| `/clases` | 73 [73–74] | 2,0 s [1,9–2,0] | 9,0 s [8,8–9,1] | 0,000 [0,000–0,000] | 0 ms [0–0] | 2,5 s [2,5–2,6] |
| `/contacto` | 74 [73–88] | 2,0 s [1,8–2,9] | 8,8 s [3,1–9,0] | 0,000 [0,000–0,000] | 0 ms [0–0] | 2,8 s [2,6–3,1] |

- **Advertencia de CPU** («The tested device appears to have a slower CPU than Lighthouse expects»): 0 de 15 corridas en esta tanda. En la primera corrida única (18:01–18:03 UTC) apareció en 4 de 5 (todas menos el inicio). El equipo es el mismo; la carga del equipo varía entre momentos.
- El inicio y el contacto tienen rangos amplios: una de sus tres corridas salió mucho mejor (LCP de 4,0 s y 3,1 s). La mediana descarta esos extremos. Para comparar una mejora, repite 3 corridas con este mismo comando y compara medianas.
- Comando: `pnpm dlx lighthouse@12.8.2 <url> --form-factor=mobile --only-categories=performance --output=json --chrome-flags="--headless=new" --quiet`.

Corrida única previa (18:01–18:03 UTC), como referencia, no como cifra base: puntaje 56 / 73 / 69 / 70 / 70; LCP 10,1 / 9,9 / 9,4 / 9,0 / 9,0 s; CLS 0,001 / 0,016 / 0,002 / 0 / 0, en el orden inicio, galería, taller, clases, contacto. Peticiones según Lighthouse: 30 / 25 / 24 / 24 / 23, y peso total: 1 765 316 / 1 756 156 / 1 418 783 / 1 409 160 / 1 344 722 B.
- Elemento LCP: en el inicio, la imagen de la portada (`header.hero … figure.hero-pane > img`); en la galería, la primera obra (`article.reveal > figure > img`).
- Lighthouse cuenta más peticiones que Playwright porque incluye el *beacon* y sus consecuencias, y mide en 412 px.

### 1.7 Medición posterior a la 01-06 (producción, 2026-12-10)

Medición en producción después de desplegar `icon_names` (iteración 01-06), con los mismos métodos de las secciones 1.2 y 1.6. Las cifras anteriores se conservan como base. Detalle en [bitacora-01-06-produccion.md](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-06-produccion.md).

**Fuentes `woff2`.** Playwright 390 × 844, navegador cerrado entre páginas; bytes con `curl` (`Accept-Encoding: br, gzip`).

| Página | `woff2` base (01-02) | `woff2` 01-06 | Meta ≤ 150 000 B |
| :----- | ----: | ----: | :-- |
| `/` | 1 277 644 | 143 752 | Cumple |
| `/galeria` | 1 249 624 | 105 348 | Cumple |
| `/taller` | 1 249 624 | 105 348 | Cumple |
| `/clases` | 1 249 624 | 105 348 | Cumple |
| `/contacto` | 1 249 624 | 105 348 | Cumple |

- Material Symbols (subconjunto): 2 684 B. Antes pesaba 1 146 960 B.
- Fuentes de texto: 102 664 B (Playfair Display, Cinzel y Montserrat por `/s/`), más 38 404 B de Playfair Display itálica en el inicio.
- En el inicio, las fuentes de texto ahora se piden por `/s/` y no por `/l/font?kit=`.

**Lighthouse móvil.** Lighthouse 12.8.2, mismo comando que la sección 1.6, mediana de 3 corridas [mín.–máx.]. Corridas entre las 00:15 y las 00:19 UTC del 2026-12-11 (2026-12-10 en Chile), en el orden inicio → contacto, repetido tres veces. 15 corridas con `exit=0`.

| Página | Puntaje | FCP | LCP | CLS | TBT | Speed Index | Peso total (B) | Peticiones |
| :----- | ------: | --: | --: | --: | --: | ----------: | -------------: | ---------: |
| `/` | 80 [80–82] | 3,3 s [3,3–3,3] | 4,0 s [3,8–4,1] | 0,000 [0,000–0,000] | 0 ms [0–0] | 3,6 s [3,5–3,7] | 621 173 [621 144–621 177] | 30 |
| `/galeria` | 90 [87–96] | 2,1 s [1,9–2,9] | 3,3 s [2,1–3,4] | 0,000 [0,000–0,000] | 0 ms [0–0] | 2,9 s [2,9–3,2] | 621 980 [621 963–621 987] | 25 |
| `/taller` | 86 [86–89] | 2,9 s [2,0–3,0] | 3,4 s [3,3–3,5] | 0,000 [0,000–0,000] | 0 ms [0–0] | 3,4 s [3,0–3,9] | 274 735 [274 735–274 756] | 24 |
| `/clases` | 90 [88–91] | 2,0 s [1,9–2,7] | 3,4 s [3,3–3,4] | 0,000 [0,000–0,000] | 0 ms [0–0] | 2,6 s [2,1–3,1] | 275 061 [275 036–275 080] | 24 |
| `/contacto` | 91 [88–97] | 2,0 s [1,9–3,0] | 3,1 s [2,2–3,2] | 0,000 [0,000–0,000] | 0 ms [0–22] | 2,9 s [2,8–3,3] | 200 632 [200 620–200 664] | 23 |

- **Advertencia de CPU:** apareció en 0 de 15 corridas.
- **Consola** (Playwright, nivel `warning`): en cada página, 1 error (`ERR_BLOCKED_BY_CLIENT` del *beacon*, el mismo de la sección 1.3) y 0 advertencias.

### 1.8 Medición en Workers (producción, 2026-12-12, iteración 02-06)

Medición del sitio servido desde el Worker `natalia-martinez`, con los mismos métodos de las secciones 1.2 y 1.7, para compararlo con la §1.7 (las anteriores se conservan). Detalle y comparación en [bitacora-02-06.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-06.md).

- **Qué se midió:** el contenido de `cce9c7b` (último commit que tocó algo publicado; los posteriores, hasta `97a585d`, solo cambian `_planificacion/`). El HTML, el CSS y los 9 módulos JS publicados tienen el mismo SHA-256 que `git show HEAD:ruta`. Versión del Worker: `48a6eba2-6aa2-43dd-82ed-78b05b6481b5` (declarada por el desarrollador; el agente no puede consultarla). Recursos con `Cache-Control: public, max-age=0, must-revalidate`.
- **Cambio esperado de peso:** desde el despliegue por Workers Builds el HTML y los módulos se sirven con LF; antes se subían con CRLF (inicio 25 341 → 24 940 B sin comprimir).
- **DNS:** normal, sin `--resolve`. Comando de Lighthouse: el de la sección 1.6.

**`woff2` por página** (Playwright 390 × 844, navegador cerrado entre páginas; bytes con `curl`, `Accept-Encoding: br, gzip`, sobre las URL que pidió Playwright):

| Página | `woff2` §1.7 | `woff2` 02-06 |
| :----- | ----: | ----: |
| `/` | 143 752 | 143 752 |
| `/galeria`, `/taller`, `/clases`, `/contacto` | 105 348 | 105 348 |

**Lighthouse móvil.** Lighthouse 12.8.2, mediana de 3 corridas [mín.–máx.]. Corridas entre las 19:28 y las 19:33 UTC, en el orden inicio → contacto, repetido tres veces. 15 corridas con `exit=0` y `lighthouseVersion` 12.8.2 en las 15.

| Página | Puntaje | FCP | LCP | CLS | TBT | Speed Index | Peso total (B) | Peticiones |
| :----- | ------: | --: | --: | --: | --: | ----------: | -------------: | ---------: |
| `/` | 81 [80–81] | 3,4 s [3,3–3,4] | 3,9 s [3,7–3,9] | 0,000 [0,000–0,000] | 0 ms [0–0] | 3,8 s [3,7–3,8] | 621 136 [621 135–621 137] | 29 |
| `/galeria` | 86 [85–89] | 3,0 s [2,0–3,1] | 3,4 s [3,4–3,5] | 0,000 [0,000–0,000] | 0 ms [0–0] | 3,0 s [2,8–3,1] | 622 885 [622 855–622 910] | 25 |
| `/taller` | 86 [85–89] | 3,0 s [2,0–3,0] | 3,4 s [3,3–3,4] | 0,000 [0,000–0,000] | 0 ms [0–2] | 3,7 s [3,4–3,8] | 275 723 [275 713–275 756] | 24 |
| `/clases` | 90 [86–91] | 2,0 s [2,0–2,8] | 3,3 s [3,3–3,4] | 0,000 [0,000–0,000] | 0 ms [0–0] | 2,8 s [2,1–3,2] | 276 106 [276 105–276 111] | 24 |
| `/contacto` | 88 [88–91] | 3,0 s [2,0–3,0] | 3,2 s [3,0–3,2] | 0,000 [0,000–0,000] | 0 ms [0–17] | 3,0 s [2,8–3,0] | 200 506 [200 462–200 511] | 22 |

- **Advertencia de CPU** («The tested device appears to have a slower CPU than Lighthouse expects»): apareció en 0 de 15 corridas (`runWarnings` vacío en las 15; `benchmarkIndex` entre 1 207 y 1 899).
- **Consola** (Playwright, nivel `warning`, 390 × 844): en cada página, 1 error (`ERR_BLOCKED_BY_CLIENT` del *beacon*, el mismo de la sección 1.3) y 0 advertencias.
- **Peso total:** con la regla de rangos de la iteración, galería, taller y clases pesan más que en §1.7 (+905, +988 y +1 045 B, +0,15 % a +0,38 %); inicio y contacto pesan menos (−37 y −126 B). La causa no está establecida; el desarrollador aceptó el aumento el 2026-12-12 sin destino. Para futuras mediciones, guardar el desglose por petición (que §1.7 y esta sección no conservaron).
- **Peticiones:** 29, 25, 24, 24 y 22 (§1.7: 30, 25, 24, 24 y 23): una menos en inicio y contacto.
- **Datos de campo de Web Analytics:** no se usan como línea base ni como comparación (mezclan el servicio por Pages y por Workers, y tienen muy pocas muestras).

## 2. Lo que no se pudo medir

- **INP: sin datos.** Necesita interacción de personas reales (datos de campo), y Lighthouse no lo mide. Tampoco hay cifra del desarrollador al 2026-12-10. Si más adelante aparece en el panel de Cloudflare Web Analytics, se agrega con su fecha y su fuente.
- **Datos de campo de LCP y CLS:** sin datos, por el mismo motivo.
- **Peso de las imágenes diferidas** que se cargan al desplazarse: no se desplazó la página, porque hacerlo con Playwright requiere herramientas que interactúan con ella. Sus bytes individuales están en la tabla 1.5.

# Bitácora 02-05 · Despliegue en Workers y cambio de DNS

- **Fecha:** 2026-12-12
- **Agente:** Claude Code (Opus 5.5)
- **Rama:** iteracion/02-05-despliegue-workers-y-dns
- **Estado final:** En curso (corte hecho y verificado con `curl`; quedan criterios abiertos, ver «Criterios de aceptación»)

## Resumen

Con OK del desarrollador se agregó `routes` con `custom_domain: true` (apex y `www`) a `wrangler.jsonc` y se actualizó su comentario de la línea 2. El desarrollador desplegó el commit `e16c891` y el Worker sirve `nataliamartinez.cl`. **Desviación:** el proyecto de Pages se borró antes del corte, así que no hubo paso (b) ni reversión posible. El agente midió producción con `curl` (tareas 3 a 6); la consola con Playwright no se pudo leer por una caché negativa de DNS en el equipo local.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `wrangler.jsonc` | `routes` con `custom_domain: true` para `nataliamartinez.cl` y `www.nataliamartinez.cl`; comentario de la línea 2 actualizado (commit `e16c891`, del desarrollador) |
| `iteracion-02-05-despliegue-workers-y-dns.md` | Respuestas de la evidencia, criterios ajustados por la desviación y marcados con evidencia |
| `bitacoras/bitacora-02-05.md` | Nueva |
| `00_producto/decisiones.md` | RDA-012 `Aceptada`; RDA-003 reemplazada por RDA-012 |
| `00_producto/linea-base-produccion.md` | §1.1 con los códigos medidos en el Worker |
| `00_producto/registro-pendientes.md` | Backlog, decisiones abiertas e historial |

## Evidencia del desarrollador (declarada, 2026-12-12)

- Proyecto de Pages **borrado** el 2026-12-11 hacia las 23:30 (hora local), antes del corte. Sin paso (b) y sin reversión posible.
- Paso (a): salida pegada; `wrangler 4.172.1`, Node v24.16.0, 18 archivos subidos, `No targets deployed`, versión `3eedec51-86fb-455b-bbc5-a6988fccd9ea`. La salida **no muestra** la `compatibility_date` ni la versión de `workerd`, así que la fecha no se confirma. No se informó la comprobación en el panel.
- Paso (c): commit `e16c891`, versión `e36b7a33-6eed-4680-bad7-0271dfb625f7`, 2026-12-12 11:31 (hora local); dos *custom domains* listados, sin errores ni advertencias. La zona no tenía registros DNS: no hubo conflicto, y Cloudflare creó dos registros de tipo Worker, proxied.
- Interrupción: desde el borrado de Pages (~23:30 del 11) hasta el deploy (11:31 del 12), unas 12 h, **sin sondeo**: la duración se deduce de las horas declaradas, no se midió.
- El `000` del sondeo local fue caché negativa de DNS del router; `curl --resolve` a una IP obtenida de 1.1.1.1 dio `200` con TLS válido.
- Subdominio `*.workers.dev`: `felipe-cuevas`.
- Paso (d): la respuesta llegó con el texto `[pegar]`, sin salidas. Las reemplazan las mediciones del agente.
- «El correo con @nataliamartinez.cl nunca existió».

## Verificación (agente, 2026-12-12 14:55 UTC)

El dominio raíz no resuelve desde este equipo (`curl` sale con código 6; Playwright, `net::ERR_NAME_NOT_RESOLVED`). `nslookup nataliamartinez.cl 1.1.1.1` → `104.21.6.9`, `172.67.134.34` y dos IPv6. Todo lo del apex se midió con `--resolve nataliamartinez.cl:443:104.21.6.9` (y `:80`). `Date` del servidor 14:53:43 GMT frente al reloj local 14:55:22 UTC: hay ~1,5 min entre las dos lecturas, que se hicieron en llamadas separadas (no es desfase de reloj).

- **URL limpias:** `/`, `/galeria`, `/taller`, `/clases`, `/contacto` → `200 text/html` (25 341, 15 152, 17 741, 22 841 y 11 444 B).
- **`.html`:** los cinco → `308` a su URL limpia (`/index.html` → `/`). `/galeria/` → `308` `/galeria`.
- **Ruta inexistente** `/zz-no-existe` → `404`, sin `content-type`, 0 B.
- **Comparación con Pages:** `/index` → `307` `/`; `/index/` → `307` `/index`; `/galeria.html/` → `404`; `/Galeria` → `404`. Coincide con `wrangler dev` de la 02-03 (`307`, `307`, `404`, `404`) y difiere de Pages (`308`, `308`, `200`, `200`). Decide el desarrollador.
- **Zona:** `http://nataliamartinez.cl/` → `301` `https://nataliamartinez.cl/`. `https://www.nataliamartinez.cl/` → `301` `https://nataliamartinez.cl/`. `https://www.nataliamartinez.cl/galeria.html` → `301` `https://nataliamartinez.cl/galeria.html`. `https://www.nataliamartinez.cl/clases?x=1` → `301` y con `-L` termina en `200` `https://nataliamartinez.cl/clases?x=1` (1 salto). `http://www.nataliamartinez.cl/` → `301` `https://www.…` y con `-L` termina en `200` `https://nataliamartinez.cl/` (2 saltos).
- **Cabeceras** de `/`, `tailwind.css`, `index.js`, `favicon.svg` y `og-imagen.jpg`: `Cache-Control: public, max-age=0, must-revalidate` en las cinco; una línea de `x-content-type-options: nosniff` y una de `referrer-policy: strict-origin-when-cross-origin`; sin `strict-transport-security`, sin `access-control-allow-origin` y sin `link`.
- **`*.workers.dev`:** `https://natalia-martinez.felipe-cuevas.workers.dev/` → `404`.
- **`pages.dev`:** `nslookup natalia-martinez.pages.dev 1.1.1.1` → `Non-existent domain`; `curl` → `000`.
- **Seis documentos internos** (`HEAD` y `GET`, sin parámetro y con `?cb=<aleatorio>`): los 24 pedidos → `404`, 0 B, sin `content-type`, `Age`, `ETag` ni `x-robots-tag`. Ninguno devuelve su contenido real. Medido antes del 2026-12-18, así que no prueba el vencimiento del `s-maxage`: lo hace innecesario, porque ya no hay copia.
- **SHA-256:** `tailwind.css` `415e474d…` (31 910 B) y los 9 módulos JS publicados coinciden con `public/`, 10 de 10.
- ***Beacon*:** en las cinco páginas, `beacon.min.js` = 1, token `c03f3b12` = 1 y `14df16cd` (Pages) = 0.
- **`email-decode.min.js`:** 0 en `/` y en `/contacto`. El HTML de `/contacto` trae `hola@nataliamartinez.cl` dos veces en texto plano, sin ofuscar.
- **Consola con Playwright:** no se pudo, por `net::ERR_NAME_NOT_RESOLVED` (caché negativa de DNS local; Playwright no acepta `--resolve`).

## Criterios de aceptación

Estado detallado en el archivo de la iteración. Cumplidos con evidencia: URL limpias y `.html`; `/index.html` y `/galeria/`; Always Use HTTPS; `www`; cabeceras `nosniff`, `referrer-policy`, sin `ACAO` y sin `Link`; las cuatro rutas comparadas; `*.workers.dev`; documentos internos y SHA-256; `pages.dev`. Abiertos: commit en `main`, `max-age=14400`, `compatibility_date`, `email-decode`, consola, Web Analytics, (a) en el panel. Incumplido por la desviación: Pages vivo hasta 24 h después.

## Diferencias entre lo planificado y lo encontrado

- **Pages borrado antes del corte.** El plan conservaba Pages como reversión y esperaba 24 h de visitas para decidir entre borrar y desconectar. No hubo paso (b), la interrupción duró unas 12 h en vez de minutos y no queda reversión. El sitio de Web Analytics de Pages (token `14df16cd…`) y su historial pueden haberse perdido (no verificado).
- **Caché del navegador.** Se esperaba `max-age=14400` (Browser Cache TTL de la zona). Llega `max-age=0, must-revalidate` en HTML y recursos. Hipótesis sin verificar: la regla de la zona no se aplica igual a las respuestas del Worker, o respeta la cabecera que envía Workers. Decide el desarrollador. El agente no cambia la zona.
- **Ofuscación de correos.** Se esperaba `email-decode.min.js` en `/` y `/contacto`. No aparece y el correo va en texto plano. Hipótesis sin verificar: Email Address Obfuscation no actúa sobre las respuestas del Worker.
- **Correo de contacto.** El sitio publica `hola@nataliamartinez.cl` y el desarrollador declara que ese correo nunca existió. Es un dato de la clienta publicado que no funciona. No se toca sin consulta (AGENTS.md §7 y §8).

## No se pudo verificar

- Consola de las cinco páginas y el correo visible con Playwright (DNS local).
- `compatibility_date` `2026-12-07` (la salida de (a) no la muestra).
- Comprobación de (a) en el panel (no se informó).
- Visitas en Web Analytics tras el corte (panel del desarrollador).

## Pendientes y riesgos

- Commit `e16c891` todavía no está en `main` (`git branch -a --contains e16c891`: solo la rama de la iteración y su remoto).
- Decidir sobre `max-age=0`, la ofuscación y las cuatro rutas que cambian (`307` en vez de `308`; `404` en vez de `200`).
- Resolver el correo de contacto con la clienta (PENDIENTE_CLIENTE).
- Repetir la consola con Playwright cuando la caché DNS local expire.

## Despliegue

- Lo hizo el desarrollador: `pnpm dlx wrangler@4.172.1 deploy` del commit `e16c891`, versión `e36b7a33-…`.
- Verificado en producción con `curl` (sección «Verificación»).
- Reversión a Pages: **ya no es posible** (proyecto borrado). Una reversión ahora sería desplegar una versión anterior del Worker.

## Revisión

- **Resultado frente al objetivo:** el dominio se sirve desde el Worker con las mismas URL limpias, redirecciones `308`, reglas de `www` y de HTTPS, *beacon* único y sin documentos internos. Cambian la caché del navegador, la ofuscación de correos y cuatro rutas de borde. Faltan la consola y Web Analytics.
- **Qué aprendimos:** borrar el origen anterior antes del corte elimina la reversión y alarga la interrupción. Una caché negativa de DNS en el equipo de medición puede hacer creer que el sitio está caído: hay que medir con un resolvedor externo y `--resolve`. Las reglas de la zona no se pueden dar por heredadas.
- **Qué cambia para lo que sigue:** la 02-06 mide el rendimiento con `max-age=0` en los recursos, lo que puede empeorar las visitas repetidas frente a la línea base.

## Commit sugerido

`Épica 02 - Iteración 02-05: registra el corte a Workers con Pages borrado antes, mide producción con curl y acepta RDA-012` (117 caracteres)

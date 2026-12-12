# Iteración 02-05 · Despliegue en Workers y cambio de DNS

- **Épica:** 02 · Migración a Cloudflare Workers y Web Analytics
- **Estado:** Terminada
- **Rama sugerida:** iteracion/02-05-despliegue-workers-y-dns
- **Depende de:** 02-03, 02-04
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-003 (queda reemplazada), RDA-012 (se acepta), RDA-013 (Web Analytics con *snippet* manual, ya aceptada), RDA-014 (Workers Builds desde `main`, decidida el 2026-12-12: revierte el despliegue manual)
- **Hallazgos que cierra:** AUD-01-010 *(cerrado el 2026-12-12 con la evidencia de producción de esta iteración; ver la [bitácora de cierre 4](bitacoras/bitacora-02-05-cierre-4.md))*

## Objetivo

Que `https://nataliamartinez.cl` se sirva desde el Worker de la 02-03, con las mismas rutas, redirecciones y scripts que hoy, y con `pages.dev` y `*.workers.dev` en el comportamiento decidido. El despliegue y el DNS los ejecuta el desarrollador; el agente prepara y verifica.

## Punto de partida

- `wrangler.jsonc` validado en local y con `--dry-run` (02-03), sin `routes`.
- Versión de `wrangler` elegida en la 02-03: `4.172.1`, que exige Node ≥ 22.12.0 (el equipo del desarrollador tiene Node 24.16.0 y pnpm 11.5.0, medido el 2026-12-12). La `compatibility_date` `2026-12-07` de `wrangler.jsonc` es una **inferencia** del número de `workerd` y no una comprobación: se confirma o se corrige con la primera salida de `wrangler` de esta iteración (paso (a) del corte).
- Referencia de la 02-03 (`bitacora-02-03-produccion.md`, sección 7), solo para comparar: `/index` y `/index/` dan `308` a `/` en Pages; `/galeria.html/` y `/Galeria` dan `200` con el inicio. En `wrangler dev`: `307`, `307`, `404` y `404`.
- Web Analytics decidido en la RDA-013 (02-04, `Terminada`, ya en `main`): *snippet* manual versionado en las cinco páginas con el token del sitio `nataliamartinez.cl` (`c03f3b12…4667`). El proyecto de Pages inyecta además su propio *beacon* (sitio con token `14df16cd…ffda`), que desaparece cuando el dominio sale de Pages; el del repositorio queda. **Traslape:** mientras Pages sirva el dominio, cada página tiene dos *beacons*; tras el corte debe quedar uno. En la única prueba del desarrollador (2026-12-12, una visita a `/zz-prueba-dos`) solo el sitio `nataliamartinez.cl` contó la visita y el de Pages no; esa confirmación es criterio de la 02-04 (cumplido) y no se repite aquí. Esta iteración solo verifica lo posterior al corte.
- Línea base §1.1 y `bitacora-02-01.md`: códigos actuales de `www`, `http://`, `pages.dev`, de los `.html`, de `/index.html` y de la barra final.
- Reglas de la zona que hoy actúan sobre el sitio (bitácora 02-01): Always Use HTTPS, «Redirect from WWW to root» (`301`, conserva ruta y query), Browser Cache TTL de 4 h (`max-age=14400` en los recursos), Email Address Obfuscation y HSTS deshabilitado. Se espera que sigan actuando con el Worker mientras el dominio siga proxied, pero no se da por hecho: se comprueba.
- `wrangler.jsonc` tiene `workers_dev: false` y `preview_urls: false`, y todavía no tiene `routes`: **el Worker desplegado sin dominio no tiene ninguna URL pública**, así que su despliegue previo se comprueba en el panel y no con `curl`.
- El panel de Cloudflare no permite agregar un *Custom Domain* de Worker sobre un nombre que ya tiene un registro CNAME (el que dejó Pages); `wrangler deploy` con `routes` sí lo reemplaza (declarado por el desarrollador, 2026-12-12).

## Alcance y entregables

- `routes` con `custom_domain: true` en `wrangler.jsonc` para `nataliamartinez.cl` y `www.nataliamartinez.cl` (diff mostrado al desarrollador; se aplica solo con su OK).
- Guion de corte en «Evidencia del desarrollador», con comandos, resultado esperado, qué anotar y reversión.
- Despliegue del Worker y cambio de dominio, hechos por el desarrollador.
- Verificación en producción de rutas, dominios, recursos, consola y *beacon*, en `bitacora-02-05.md`.
- RDA de la 02-03 en `Aceptada`; RDA-003 en «Reemplazada por RDA-XXX», con una línea que remite a la nueva.

## Plan técnico

- **Decisiones del desarrollador (2026-12-12), ya tomadas:**
  1. **`www`:** `custom_domain` del Worker, junto al apex. `wrangler deploy` reemplaza también su CNAME.
  2. **Verificación previa del Worker:** ninguna con `curl`. El primer paso del corte es desplegar el Worker sin dominio (sin `routes`) y comprobarlo en el panel: que el despliegue funciona, la `compatibility_date` con la primera salida de `wrangler`, y que no hay errores de cuenta ni de versión de Node.
  3. **Mecanismo de despliegue:** manual, `pnpm dlx wrangler@4.172.1 deploy`, desde el equipo del desarrollador. **Revertido el 2026-12-12 (declarado por el desarrollador, [RDA-014](../../00_producto/decisiones.md)):** el repositorio quedó conectado al Worker con Workers Builds; el corte se hizo manual, pero desde el merge a `main` despliega la nube.
  4. **`pages.dev`:** al final se borra o se desconecta el proyecto de Pages. No es parte del corte: va después de la verificación del agente y de al menos 24 h de visitas en el sitio `nataliamartinez.cl` de Web Analytics.
- **Alternativas descartadas:**
  - Subdominio de prueba con `custom_domain` (el agente lo recomendaba): descartado por el desarrollador; no se prueba el Worker con las reglas de la zona antes del corte.
  - `workers_dev: true` por un despliegue: descartado; `workers_dev` y `preview_urls` quedan en `false`.
  - `www` como registro DNS proxied solo para la regla de la zona: descartado; `www` queda declarado en la configuración versionada.
  - Workers Builds conectado al repositorio: descartado por ahora; el despliegue es manual. *(Revertido el 2026-12-12 por la RDA-014: queda conectado, rama de producción `main`, build `pnpm run build`, deploy `pnpm dlx wrangler@4.172.1 deploy` (el `npx wrangler deploy` configurado primero falló con `EBADDEVENGINES`; el `npx wrangler@4.172.1 deploy` declarado antes no era el configurado), *Preview builds* habilitados con `npx wrangler preview`, que probablemente falle igual en ramas: no probado, decide el desarrollador.)*
- **Orden del corte** (el guion ejecutable está en «Evidencia del desarrollador»):
  - (a) Desplegar el Worker **sin dominio** y comprobarlo en el panel. Se hace con `wrangler.jsonc` tal como está hoy (sin `routes`): si el bloque `routes` ya estuviera aplicado, este paso asignaría el dominio.
  - (b) Quitar `nataliamartinez.cl` y `www.nataliamartinez.cl` del proyecto de Pages (un *hostname* no puede estar en Pages y en un Worker a la vez). **Aquí empieza la interrupción.**
  - (c) Desplegar con `routes` (`wrangler deploy`), para que el Worker tome ambos dominios y reemplace los CNAME que dejó Pages. **No se agregan desde el panel:** el panel no permite un *Custom Domain* sobre un CNAME existente. **Aquí termina la interrupción.**
  - (d) Mediciones inmediatas con `curl`, con la hora de inicio y de término de la interrupción.
  - **El corte no es sin interrupción:** entre (b) y (c) el dominio no responde desde ningún lado. Conviene tener el comando de (c) listo, hacerlo en un horario de pocas visitas, anotar la hora de inicio y término y medir de inmediato.
- **Web Analytics en esta iteración.** Tras (c), el HTML publicado debe tener el *beacon* **una vez** por página (el de Pages desaparece), con el token `c03f3b12…4667`. Prueba de visitas con la ruta inexistente `/zz-prueba-dominio`: en `wrangler dev` esa ruta responde `404` sin cuerpo, así que no carga ningún *beacon* y **no** debería aparecer en Page views: es el control negativo. La prueba positiva es una visita a una página real (por ejemplo `/contacto`), revisada en Page views del sitio `nataliamartinez.cl`. El panel puede tardar en mostrar los datos (en la prueba del 2026-12-12 tardó unos 10 minutos); se revisa también al día siguiente (tarea del desarrollador 4).
- **Cabeceras en el Worker.** `Access-Control-Allow-Origin` no se espera (decisión de la 02-03). `Link` volvió en las páginas HTML de Pages tras la 02-04 y no se sabe por qué: si llega en el Worker, se registra con su valor y decide el desarrollador; no es un fallo automático.
- **Reversión:** mientras no se verifique esta iteración, el proyecto de Pages **no se borra** (ni su sitio de Web Analytics, que conserva el historial). Para volver atrás, se quita el dominio del Worker y se vuelve a agregar al proyecto de Pages; si el CNAME quedó reemplazado, el panel de Pages lo recrea al agregar el dominio (no probado). Pasos exactos en «Evidencia del desarrollador».
- **`pages.dev`:** se aplica al final, no es parte del corte: después de la verificación del agente y de al menos 24 h de visitas en el sitio `nataliamartinez.cl`, el desarrollador borra o desconecta el proyecto de Pages. **Antes de ese paso:** borrar el proyecto podría eliminar su sitio de Web Analytics y su historial (**no verificado**); el desarrollador decide entonces entre borrar y desconectar, y qué significa «desconectar» (no probado).
- **`*.workers.dev`:** desactivado por `workers_dev: false` (02-03); se comprueba con su código HTTP.
- **Regla de medición de los seis documentos internos** (`/AGENTS.md`, `/README.md`, `/package.json`, `/_planificacion/README.md`, `/.claude/settings.json` y `/.mcp.json`), por el riesgo aceptado en la 02-02 (criterio (b)): (1) medir solo **después** del cambio de DNS y no consultar esas rutas en el dominio antes (el sondeo del corte pide solo `/`): pedir una ruta pública antes de retirarla puede dejar una copia (H2, hipótesis sin probar; [bitácora 02-02-produccion-3](bitacoras/bitacora-02-02-produccion-3.md)); (2) medir cada una con `HEAD` y `GET`, sin parámetro y con `?cb=<aleatorio>`, y registrar código, `content-type`, tamaño, `Age`, `ETag` y `x-robots-tag`; (3) comparar el `Date` del servidor con el reloj local antes de calcular horas con `Age`; (4) pasa si ninguna devuelve su contenido real (código, `content-type` y cuerpo); si alguna sigue real, anotar su `Age`, su hora de almacenamiento (`Date` − `Age`) y compararla con la de las copias de la 02-02 (2026-12-11 01:49:46 UTC); (5) si esta iteración se ejecuta después del 2026-12-18 01:49:46 UTC, la misma medición comprueba también el vencimiento del `s-maxage`.

## Tareas

1. Con consulta previa, agrega `routes` con `custom_domain: true` a `wrangler.jsonc` para `nataliamartinez.cl` y `www.nataliamartinez.cl`. Antes de editar, muestra el diff exacto al desarrollador y espera su OK; no se aplica sin él.
2. Completa «Evidencia del desarrollador» con el guion de corte (pasos (a) a (d), comandos exactos, resultado esperado, qué anotar y reversión) y espera la respuesta. Pide la salida completa de `wrangler` del paso (a), para confirmar o corregir la `compatibility_date` `2026-12-07`.
3. Mide con `curl` las cinco URL limpias (`200`), sus `.html`, `/index.html` y `/galeria/` (redirección a la URL limpia con el código decidido en la 02-03), una ruta inexistente y, **solo después del cambio de dominio**, los seis documentos internos con la regla de medición del plan técnico. Mide también `/index`, `/index/`, `/galeria.html/` y `/Galeria` y compáralos con la referencia de Pages de `bitacora-02-03-produccion.md` (sección 7).
4. Mide con `curl` las reglas de la zona: `https://www.nataliamartinez.cl/`, `http://nataliamartinez.cl/`, `http://www.nataliamartinez.cl/`, `https://www.nataliamartinez.cl/galeria.html` y `https://www.nataliamartinez.cl/clases?x=1` (código, destino y saltos con `-L -w '%{num_redirects}'`); `curl -sI` de `/` y de `tailwind.css`, `index.js`, `favicon.svg` y `og-imagen.jpg` (`cache-control`, `strict-transport-security`, `access-control-allow-origin` y `link`); y el subdominio `*.workers.dev` del Worker. `https://natalia-martinez.pages.dev/` se mide una vez ahora (referencia) y de nuevo tras la tarea del desarrollador 5.
5. Compara el SHA-256 de `tailwind.css` y de los 9 módulos JS publicados con los del repositorio. Referencia de `tailwind.css` desde la 02-04: `415e474d…d6e0` (31 910 B; la anterior, `e681b79f…3cc6`, ya no rige).
6. Con `curl`, cuenta el *beacon* en el HTML publicado de las cinco páginas (`grep -o 'beacon.min.js' | wc -l`: 1 por página, con el token `c03f3b12…4667` y sin el `14df16cd…ffda` de Pages) y `email-decode.min.js` en `/` y `/contacto` (1 en cada una). Con Playwright (390 × 844, sin `filename`), lee la consola de las cinco páginas y revisa que el correo de contacto se vea completo.
7. Pasa la RDA de la 02-03 a `Aceptada` y RDA-003 a reemplazada; escribe la bitácora y actualiza el registro y la línea base §1.1 con los códigos nuevos.
8. Tras el merge a `main`, verifica el despliegue de Workers Builds: repite la tarea 5 (SHA-256 de `tailwind.css` y de los 9 módulos JS), las cabeceras de la tarea 4 y los dominios. Anota el ID y la hora de la versión nueva que pasa el desarrollador; no los inventes. *Hecha el 2026-12-12 17:48 UTC ([bitácora de cierre 3](bitacoras/bitacora-02-05-cierre-3.md)). Referencia para comparar: `git show HEAD:ruta`, no la copia de trabajo.*

## Tareas del desarrollador

1. Ejecutar el corte con el guion de «Evidencia del desarrollador»: (a) despliegue sin dominio y comprobación en el panel; (b) quitar los dos dominios de Pages; (c) `wrangler deploy` con `routes`; (d) mediciones inmediatas, con la hora de inicio y de término de la interrupción.
2. Dar el OK al diff de `routes` y commitear el cambio antes del paso (c).
3. Mantener el sitio `nataliamartinez.cl` en «JS Snippet» y el sitio de Pages sin tocar (su historial queda en su panel).
4. Tras el corte, visitar `/contacto` y `/zz-prueba-dominio` en el navegador y, al día siguiente, revisar en el panel que Web Analytics registra visitas después del cambio. *(Seguimiento sugerido, no bloqueante, por decisión del 2026-12-12.)*
5. Después de la verificación del agente y de al menos 24 h de visitas en el sitio `nataliamartinez.cl`, decidir entre borrar y desconectar el proyecto de Pages, sabiendo que borrarlo podría eliminar su sitio de Web Analytics y su historial (no verificado), y aplicarlo.

## Criterios de aceptación

> **Convención de estado (2026-12-12; se propone como P-015):** cada criterio empieza con una etiqueta en cursiva y entre paréntesis: *(cumplido)*, *(cumplido por decisión)*, *(incumplido aceptado)* con su motivo y su destino, o *(abierto)*. Las tres primeras llevan `[x]`; las abiertas, `[ ]`.

> **Ajuste del 2026-12-12 (desviación):** el desarrollador borró el proyecto de Pages el 2026-12-11 hacia las 23:30 (hora local), antes del corte. No hubo paso (b) ni reversión posible. Los criterios que suponían Pages vivo se reescriben abajo, marcados «ajustado». Evidencia en la [bitácora 02-05](bitacoras/bitacora-02-05.md), en la [bitácora de cierre](bitacoras/bitacora-02-05-cierre.md) y en la [bitácora de cierre 2](bitacoras/bitacora-02-05-cierre-2.md) (datos del panel declarados por el desarrollador y Workers Builds).

- [x] *(cumplido)* `nataliamartinez.cl` y `www.nataliamartinez.cl` están asignados al Worker como `custom_domain` y el despliegue corresponde al commit anotado por el desarrollador, que queda en `main` (evidencia del desarrollador). *Asignación: salida de (c) con dos custom domains (versión `e36b7a33-…` del commit `e16c891`) y panel, Domains (declarado, 2026-12-12): apex y `www` en Production, `workers.dev` desactivado; la salida del *build* `d7217cb1` también lista los dos (declarado). `git branch -a --contains` (2026-12-12): `e16c891` y `cce9c7b` están en `main` y `origin/main`; `main` y `origin/main` apuntan a `cce9c7b`. Detalle en la [bitácora de cierre 3](bitacoras/bitacora-02-05-cierre-3.md).*
- [x] *(cumplido)* Las cinco URL limpias responden `200` y sus `.html` responden `308` a la URL limpia (`curl`, cinco páginas). Si el código difiere, aplica lo decidido en la 02-03.
- [x] *(cumplido)* `/index.html` redirige a `/` y `/galeria/` a `/galeria`, con el código decidido en la 02-03 (`curl -w '%{http_code} %{redirect_url}'`). Motivo: hoy los dos responden `308` (bitácora 02-01). *Ambos `308`.*
- [x] *(cumplido)* Always Use HTTPS sigue vigente: `http://nataliamartinez.cl/` responde `301` a `https://nataliamartinez.cl/` (`curl`).
- [x] *(cumplido)* La regla `www` sigue vigente con `www` como `custom_domain` del Worker, con ruta y query: `https://www.nataliamartinez.cl/` responde `301` a `https://nataliamartinez.cl/`, `https://www.nataliamartinez.cl/clases?x=1` a `https://nataliamartinez.cl/clases?x=1`, y `http://www.nataliamartinez.cl/` termina en el canónico con `200` (`curl -L`, saltos comparados con la bitácora 02-01, tabla 4).
- [x] *(incumplido aceptado)* `tailwind.css`, `index.js`, `favicon.svg` y `og-imagen.jpg` envían `max-age=14400` (Browser Cache TTL de la zona), y ninguna respuesta envía `strict-transport-security`, igual que hoy (`curl -sI`). *Motivo: llega `public, max-age=0, must-revalidate` en las cinco respuestas medidas; HSTS ausente, como se esperaba. Destino: 02-06 (tarea 7), que propone con consulta previa una regla `Cache-Control` para `/static/*` que restituya 4 h; riesgo: sin hash en el nombre, copia vieja hasta 4 h tras cada despliegue. Decisión del desarrollador, 2026-12-12.*
- [x] *(cumplido)* `nosniff` y `referrer-policy` llegan una sola vez en `/`, en `tailwind.css` y en un recurso de `static/`, y no llega `Access-Control-Allow-Origin` (decisión de la 02-03). Si llega `Link`, se registra con su valor y decide el desarrollador: no es un fallo automático (en Pages volvió tras la 02-04 sin causa conocida; referencia de la 02-03: una línea de cada cabecera, `Access-Control-Allow-Origin: *` presente y `Link` ausente, `bitacora-02-03-produccion.md`).
- [x] *(cumplido por decisión)* `/index`, `/index/`, `/galeria.html/` y `/Galeria` medidos en el Worker (código, destino, `content-type` y tamaño) y comparados con la referencia de Pages (`/index` y `/index/`: `308` a `/`; `/galeria.html/` y `/Galeria`: `200` con el inicio de 25 170 B) y con `wrangler dev` de la 02-03 (`307`, `307`, `404`, `404`). *El desarrollador acepta `307`, `307`, `404` y `404`, iguales a `wrangler dev` (2026-12-12).*
- [x] *(cumplido)* La `compatibility_date` `2026-12-07`, inferida en la 02-03, se confirma o se corrige con la primera salida de `wrangler` de esta iteración, la del paso (a). *Datos del panel declarados por el desarrollador (2026-12-12): Settings → Runtime, Compatibility date `2026-12-07`, flags vacío; coincide con `wrangler.jsonc`. La salida de (a) no trae advertencias. `pnpm view wrangler@4.172.1 dependencies.workerd` → `1.20261207.1` (declarado). La fecha máxima admitida sigue inferida. El comentario de `wrangler.jsonc` se corrige solo con el OK del desarrollador (diff propuesto en la bitácora de cierre 2).*
- [x] *(incumplido aceptado)* `email-decode.min.js` aparece en el HTML publicado de `/` y `/contacto` (`curl` + `grep -c`), como hoy por la ofuscación de correos de la zona. *Motivo: causa externa; 0 en ambas y el correo va en texto plano. `hola@nataliamartinez.cl` no existe y sigue como `PENDIENTE_CLIENTE`. Hipótesis sin verificar: la ofuscación de la zona no actúa sobre respuestas del Worker. Destino: sin acción (decisión del desarrollador, 2026-12-12).*
- [x] *(cumplido)* `*.workers.dev` del Worker no sirve el sitio: responde un código distinto de `200`, o `301`/`308` al canónico (`curl`). *`natalia-martinez.felipe-cuevas.workers.dev` → `404`; el panel muestra `workers.dev` desactivado (declarado).*
- [x] *(cumplido)* Los seis documentos internos no devuelven su contenido real, medidos **solo después del cambio de DNS** con la regla de medición del plan técnico (cierra el criterio (b) y el riesgo aceptado de la 02-02, con el vencimiento del 2026-12-18 01:49:46 UTC si corresponde); y `tailwind.css` (referencia `415e474d…d6e0`, 31 910 B) y los 9 módulos JS publicados tienen el mismo SHA-256 que el repositorio. *Medido el 2026-12-12 sobre el despliegue manual `e36b7a33`; se repite tras el merge (criterio de Workers Builds, abajo).*
- [x] *(cumplido)* Consola de las cinco páginas sin errores propios del sitio (solo el *beacon* bloqueado por `--allowed-origins`, como en la línea base §1.3), y el *beacon* aparece exactamente una vez en el HTML publicado de cada página después del DNS (el de Pages ya no se inyecta; token `c03f3b12…4667`). *Beacon: 1 por página, `c03f3b12` = 1, `14df16cd` = 0. Consola medida el 2026-12-12 15:25 UTC con el DNS normal, Playwright 390 × 844: un solo mensaje por página, `net::ERR_BLOCKED_BY_CLIENT` del `beacon.min.js`; el correo de contacto se ve completo ([bitácora de cierre](bitacoras/bitacora-02-05-cierre.md)).*
- [x] *(cumplido por decisión)* Web Analytics registra visitas después del cambio de dominio en el sitio `nataliamartinez.cl` (evidencia del desarrollador, panel): visita a una página real revisada en Page views, y la ruta inexistente `/zz-prueba-dominio` como control negativo tras el DNS (no debería aparecer). *Cerrado con evidencia indirecta por decisión del desarrollador (2026-12-12), que acepta que **no se probó** el registro de visitas posteriores al corte. Evidencia: (1) el *beacon* aparece una vez por página con el token `c03f3b12` en producción tras el corte (`curl` del agente, 2026-12-12 17:48 UTC); (2) el mismo mecanismo ya contó una visita antes del corte (02-04, `/zz-prueba-dos`); (3) el panel registra el host `nataliamartinez.cl`. Panel declarado (5 PDF, 11/12 a 12/12/2026, capturados el 12/12 a las 14:57 y 14:58 hora local, sin filtro horario): 5 Visits y 5 Page views, `/` 3 y `/zz-prueba-dos` 2; no aparecen `/contacto` ni `/zz-prueba-dominio`. **Límite:** los PDF no tienen resolución horaria, así que no distinguen vistas anteriores al corte (14:31 UTC) de posteriores; no hay prueba de visitas posteriores al corte ni un control negativo concluyente (no se sabe si `/zz-prueba-dominio` se visitó). Riesgo aceptado por el desarrollador; la revisión de Page views queda como seguimiento sugerido, no bloqueante. Detalle en la [bitácora de cierre 4](bitacoras/bitacora-02-05-cierre-4.md).*
- [x] *(cumplido por decisión)* (ajustado) El despliegue previo sin dominio (paso (a)) se hizo, con la salida de `wrangler` guardada, y la interrupción quedó anotada con su hora de inicio y de término. *Salida de (a) guardada: `No targets deployed`, versión `3eedec51-…`. La comprobación en el panel no se hizo en su momento; el desarrollador da el criterio por cumplido (2026-12-12). Panel, Deployments (declarado): `e36b7a33` (activa) y `3eedec51`, ambas Ready, Manually deployed, Wrangler, «2h ago». Sin paso (b): la interrupción va del borrado de Pages (~23:30 del 11, hora local) al deploy de (c) (11:31 del 12), unas 12 h, declarada y sin sondeo.*
- [x] *(incumplido aceptado)* (ajustado) ~~El proyecto de Pages sigue existiendo hasta la verificación y 24 h de visitas.~~ *Motivo: desviación; el desarrollador lo borró antes del corte. Destino: ninguno, queda registrado; el historial del sitio de Web Analytics de Pages puede haberse perdido (no verificado).*
- [x] *(cumplido)* (ajustado) `https://natalia-martinez.pages.dev/` no sirve el sitio. *`nslookup … 1.1.1.1` → `Non-existent domain`; `curl` → `000`.*
- [x] *(cumplido)* Despliegue tras el merge (Workers Builds, RDA-014): SHA-256 de `tailwind.css` (referencia `415e474d…d6e0`, 31 910 B) y de los 9 módulos JS publicados iguales a los del repositorio, cabeceras y dominios sin cambios (tarea 8). *Medido el 2026-12-12 17:48 UTC, sin `--resolve`: `tailwind.css` `415e474d` (31 910 B), los 9 módulos JS, los 5 HTML, `styles.css` y `favicon.svg` publicados = `git show HEAD:ruta` (LF); la copia de trabajo (CRLF) difiere en esos 16 archivos de texto y coincide en `tailwind.css` y `og-imagen.jpg`. Cinco URL `200`; `.html` `308`; `/index.html` y `/galeria/` `308`; `http://` y `www` `301`; `nosniff` y `referrer-policy` una vez en `/`, `tailwind.css`, `index.js`, `favicon.svg` y `og-imagen.jpg`; sin `ACAO`, `Link` ni HSTS; `cache-control: public, max-age=0, must-revalidate`; seis documentos internos y `workers.dev` `404`; *beacon* 1 por página con `c03f3b12`. Versión `48a6eba2-6aa2-43dd-82ed-78b05b6481b5`, *build* `d7217cb1`, 17:40:29 → 17:41:25 UTC (declarado). Consola: solo el *beacon* bloqueado en las cinco páginas.*

## Riesgos

- Interrupción entre quitar los dominios de Pages y asignarlos al Worker (pasos (b) y (c)): no se puede evitar con el panel, se acorta con el comando listo y se mide de inmediato; se revierte como dice el guion.
- Las reglas de la zona (Always Use HTTPS, `www`, caché de 4 h, ofuscación de correos) podrían no aplicarse igual a las respuestas del Worker, y la de `www` con `www` como `custom_domain` no está probada. Si un criterio de zona falla, se registra con su medición y decide el desarrollador; el agente no cambia la zona.
- `wrangler deploy` con `routes` podría pedir confirmación o fallar al reemplazar los CNAME de Pages (el desarrollador declara que los reemplaza; no está probado en este proyecto): se anota el texto exacto y, si el dominio no vuelve a responder, se aplica la reversión.
- La `compatibility_date` `2026-12-07` es una inferencia; si `wrangler` la rechaza o la ajusta, se corrige antes del paso (c).
- Borrar el proyecto de Pages podría eliminar su sitio de Web Analytics y su historial (no verificado): por eso `pages.dev` va al final y el desarrollador decide entonces entre borrar y desconectar.
- Copias antiguas de los seis documentos internos en el dominio (riesgo aceptado por el desarrollador en la 02-02, criterio (b)): vencen el 2026-12-18 01:49:46 UTC según lo calculado, o con la migración, lo que ocurra primero; que la migración las retire es un supuesto sin verificar. Se mide solo después del cambio de dominio.
- Cabeceras que Pages agregaba por defecto pueden faltar en Workers, y `Link` podría llegar sin que se espere: se comparan con el inventario 02-01 y con lo resuelto en la 02-03; lo que falte se propone, no se agrega en esta iteración.

## Despliegue

- El corte lo ejecutó el desarrollador (AGENTS.md §7), manual con `pnpm dlx wrangler@4.172.1 deploy` y en el orden del guion. Desde el 2026-12-12 el repositorio está conectado al Worker con Workers Builds (RDA-014): el merge a `main` despliega; el agente no hace push, merge ni despliegues. El comando de despliegue que funciona es `pnpm dlx wrangler@4.172.1 deploy`; `npx` falla (AGENTS.md §6).
- Verificación después de publicar: tareas 3 a 6 (corte) y tarea 8 (tras el merge).
- Reversión: quitar el dominio del Worker y volver a asignarlo al proyecto de Pages, que se conserva hasta cerrar esta iteración (pasos en «Evidencia del desarrollador»).

## Fuera de alcance

- Medir rendimiento contra la línea base (02-06).
- Cambios de contenido o diseño.
- ~~Workers Builds o cualquier despliegue automático.~~ *(Revertido el 2026-12-12: el desarrollador conectó Workers Builds; ver RDA-014. Su configuración la hace el desarrollador; el agente solo verifica el resultado.)*
- Una página 404 propia (propuesta en el registro).

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Subdominio `*.workers.dev` de la cuenta, para medirlo.
- ~~Decisión final sobre el proyecto de Pages: borrarlo o desconectarlo.~~ Resuelto: se borró el 2026-12-11, antes del corte.

## Evidencia del desarrollador

Desplegar, configurar dominios y DNS, y ver el panel de Cloudflare son tareas que solo hace el desarrollador (AGENTS.md §7; decisión del 2026-12-10 para esta iteración). El agente completa fecha, hora y commit al ejecutar la iteración.

- **Fecha y hora de las pruebas:** 2026-12-12 14:55 UTC (mediciones del agente)
- **Commit desplegado:** hash corto en (a): `d968a56` · hash corto en (c): `e16c891` · Workers Builds, tras el merge: `cce9c7b` (declarado)
- **Desviación:** el proyecto de Pages se borró el 2026-12-11 hacia las 23:30 (hora local), antes del corte. Los pasos (b) y «Reversión» no se ejecutaron y ya no aplican.

### Qué intentó el agente

| Dato | Qué intentó | Por qué no pudo |
| :--- | :---------- | :-------------- |
| Despliegue y asignación de dominio | — | Prohibido para el agente (AGENTS.md §7); lo ejecuta el desarrollador por decisión de la épica |
| Visitas en Web Analytics | Contar el *beacon* en el HTML publicado | El HTML prueba que el script se carga, no que el panel registre visitas; el agente no tiene acceso al panel |

### Guion de corte

Mínimo y en orden. Los resultados esperados son lo que prevé el agente a partir de la documentación y las mediciones de la 02-03; **ninguno está probado en este proyecto**. Las horas se anotan en UTC (`date -u`). Los comandos están pensados para Git Bash. Si un paso no da lo esperado, **no sigas al siguiente**: anota el texto exacto y avisa.

**Antes de empezar**

```bash
node --version
pnpm dlx wrangler@4.172.1 whoami
git branch --show-current && git rev-parse --short HEAD && git status --short
```

- **Esperado:** Node ≥ 22.12.0 (el agente midió v24.16.0 en este equipo); `whoami` muestra la cuenta que tiene `nataliamartinez.cl` (si hay más de una, anota cuál); la rama de la iteración, sin cambios sin commitear.
- **Anota:** versión de Node, cuenta, hash del commit.
- **Orden de edición:** el paso (a) se hace con `wrangler.jsonc` sin `routes`. El agente aplica el bloque `routes` solo después de tu OK, que conviene dar **después** de (a).

**(a) Desplegar el Worker sin dominio y comprobarlo en el panel**

```bash
pnpm dlx wrangler@4.172.1 deploy
```

- **Esperado:** termina sin errores, sube los archivos de `public/`, informa el nombre `natalia-martinez` y un identificador de versión, y no muestra ninguna URL pública ni dominio (por `workers_dev: false`, sin `routes`). Si `wrangler` advierte sobre la `compatibility_date`, la advertencia lo dirá.
- **Panel:** Workers y Pages → el Worker `natalia-martinez` (el de tipo Worker, no el de Pages): la versión desplegada aparece activa; Settings → Domains & Routes no lista ningún dominio.
- **Anota:** la salida completa (pégala en la respuesta 1), la hora, el identificador de versión y cualquier mensaje sobre la fecha de compatibilidad, la versión de Node o la cuenta.
- **Si falla o advierte:** no sigas a (b). El agente corrige `wrangler.jsonc` (con tu consulta) y repites (a).

**Antes de (b): sondeo en una segunda terminal**

```bash
while true; do printf '%s ' "$(date -u +%H:%M:%S)"; curl -s -o /dev/null -m 5 -w '%{http_code}\n' https://nataliamartinez.cl/; sleep 2; done
```

- Pide solo `/`: no consultes en el dominio los seis documentos internos antes del corte (regla de medición).
- **Esperado:** `200` hasta (b); luego otro código o `000` (la interrupción); `200` de nuevo cuando el Worker toma el dominio. Se detiene con Ctrl+C cuando el `200` es estable.
- **Anota:** la hora de la primera línea que deja de dar `200` y la de la primera que vuelve a darlo de forma estable.

**(b) Quitar los dos dominios del proyecto de Pages (empieza la interrupción)**

- **Panel:** Workers y Pages → el proyecto de **Pages** `natalia-martinez` → Custom domains → quita `nataliamartinez.cl` y `www.nataliamartinez.cl`. Antes, anota la hora (`date -u`); es el inicio de la interrupción.
- **Esperado:** los dos dominios dejan de aparecer en el proyecto de Pages; el proyecto y su sitio de Web Analytics siguen existiendo.
- **Anota:** hora de inicio, y si los registros de `nataliamartinez.cl` y `www` siguen en DNS → Records (sí o no, y de qué tipo).

**(c) Desplegar con `routes` (termina la interrupción)**

Con el bloque `routes` ya aplicado y commiteado (tras tu OK al diff), desde el commit que quieras publicar (ver la tarea del desarrollador 2):

```bash
pnpm dlx wrangler@4.172.1 deploy
```

- **Esperado:** termina sin errores y lista los dos dominios como *custom domains* (`nataliamartinez.cl` y `www.nataliamartinez.cl`); el sondeo vuelve a `200`. El certificado podría tardar unos minutos en emitirse (no probado).
- **Panel:** el Worker → Settings → Domains & Routes lista los dos dominios.
- **Anota:** la salida completa, el identificador de versión, el hash del commit y la hora de término (primer `200` estable del sondeo). Si `wrangler` pide confirmación o falla al reemplazar los CNAME, copia el texto exacto.
- **Límite sugerido:** si pasan más de 10 minutos sin `200` estable, aplica la reversión (decides tú el plazo).

**(d) Mediciones inmediatas**

```bash
curl -s -o /dev/null -w '%{http_code} %{redirect_url}\n' https://nataliamartinez.cl/
curl -s -o /dev/null -w '%{http_code} %{redirect_url}\n' https://nataliamartinez.cl/galeria
curl -s -o /dev/null -w '%{http_code} %{redirect_url}\n' https://nataliamartinez.cl/galeria.html
curl -s -o /dev/null -w '%{http_code} %{redirect_url}\n' http://nataliamartinez.cl/
curl -s -o /dev/null -w '%{http_code} %{redirect_url}\n' 'https://www.nataliamartinez.cl/clases?x=1'
curl -sI https://nataliamartinez.cl/ | grep -iE '^(HTTP|x-content-type-options|referrer-policy|link|access-control-allow-origin|cache-control|strict-transport-security)'
curl -s https://nataliamartinez.cl/ | grep -o 'beacon.min.js' | wc -l
```

- **Esperado, en orden:** `200`; `200`; `308` a `https://nataliamartinez.cl/galeria`; `301` a `https://nataliamartinez.cl/`; `301` a `https://nataliamartinez.cl/clases?x=1`; en las cabeceras de `/`: `HTTP/… 200`, una línea de `x-content-type-options: nosniff` y una de `referrer-policy`, sin `access-control-allow-origin` y sin `strict-transport-security` (`cache-control` y `link`: se anota lo que llegue; no se espera nada concreto); *beacon*: `1`.
- **Anota:** las siete salidas tal cual, y las horas de inicio y término de la interrupción con su duración. El resto de las mediciones (tareas 3 a 6) las hace el agente cuando avisas.

**Reversión** (si (c) no deja el dominio funcionando o una medición de (d) no se puede aceptar)

1. Panel: el Worker `natalia-martinez` → Settings → Domains & Routes → elimina `nataliamartinez.cl` y `www.nataliamartinez.cl`.
2. No vuelvas a ejecutar `wrangler deploy` mientras `wrangler.jsonc` tenga `routes`: volvería a asignar los dominios al Worker. Si la reversión se mantiene, el agente quita el bloque `routes` (con tu consulta).
3. Panel: el proyecto de Pages → Custom domains → agrega `nataliamartinez.cl` y `www.nataliamartinez.cl`. Si el CNAME quedó reemplazado, el panel de Pages lo recrea (no probado); si no lo hace, créalo en DNS → Records y anota el texto del panel.
4. Mide `https://nataliamartinez.cl/` hasta el `200` estable y anota la hora de término de la reversión. Con Pages sirviendo otra vez, volverán los dos *beacons* por página.

**Después del corte (no es parte de la interrupción)**

- Visita en el navegador, sin bloqueador, `https://nataliamartinez.cl/contacto` (prueba positiva) y `https://nataliamartinez.cl/zz-prueba-dominio` (control negativo); avisa al agente para que mida (tareas 3 a 6).
- Al día siguiente, revisa Page views del sitio `nataliamartinez.cl`.
- Cuando el agente termine su verificación y hayan pasado al menos 24 h de visitas en ese sitio, decide qué pasa con el proyecto de Pages (tarea del desarrollador 5). Borrarlo podría eliminar su sitio de Web Analytics y su historial (no verificado).

### Qué necesita del desarrollador

1. **Dato:** salida completa de `wrangler` del paso (a) y comprobación en el panel · **Para qué criterio:** despliegue previo sin dominio y `compatibility_date` · **Cómo obtenerlo:** ejecuta el paso (a) del guion y pega la salida.
   - **Respuesta:** salida pegada (2026-12-12): `wrangler 4.172.1`, Node v24.16.0, 18 archivos subidos, `No targets deployed`, versión `3eedec51-86fb-455b-bbc5-a6988fccd9ea`, sin advertencias de fecha. No muestra la `compatibility_date`. Datos del panel, capturas del desarrollador (2026-12-12, declarados): Settings → Runtime, Compatibility date `2026-12-07`, flags vacío, Cache: Disabled (no se sabe qué controla; va a la 02-06); Deployments con `e36b7a33` (activa) y `3eedec51`, ambas Ready, Manually deployed, Wrangler, «2h ago»; Domains: apex y `www` en Production, `workers.dev` desactivado; Overview: Bindings 0, Logs y Traces desactivados, Metrics no disponible para Workers solo con estáticos. `pnpm view wrangler@4.172.1 dependencies.workerd` → `1.20261207.1`.
2. **Dato:** despliegue con `routes` hecho, commit desplegado, dominios asignados al Worker y horas de inicio y término de la interrupción · **Para qué criterio:** dominios asignados al Worker, duración de la interrupción · **Cómo obtenerlo:** pasos (b) y (c) del guion; luego, en el Worker → Settings → Domains & Routes, confirma que aparecen los dos dominios.
   - **Respuesta:** sin paso (b): Pages se borró antes (~23:30 del 11, hora local). (c): commit `e16c891`, versión `e36b7a33-6eed-4680-bad7-0271dfb625f7`, 11:31 del 12 (hora local); dos custom domains listados, sin errores ni advertencias. La zona no tenía registros DNS; Cloudflare creó dos registros tipo Worker, proxied. El `000` del sondeo local fue caché negativa de DNS; `curl --resolve` dio `200` con TLS válido.
3. **Dato:** salidas de las mediciones inmediatas del paso (d) · **Para qué criterio:** redirecciones, cabeceras y *beacon* · **Cómo obtenerlo:** ejecuta los comandos del paso (d) y pégalos.
   - **Respuesta:** llegó el texto `[pegar]`, sin salidas. Las reemplazan las mediciones del agente del 2026-12-12 14:55 UTC ([bitácora](bitacoras/bitacora-02-05.md)).
4. **Dato:** visitas registradas en Web Analytics después de la hora del corte, en el sitio `nataliamartinez.cl`, y que `/zz-prueba-dominio` no aparece · **Para qué criterio:** Web Analytics registra visitas · **Cómo obtenerlo:** Analytics & Logs → Web Analytics → sitio → filtra desde la hora del corte y anota el número de visitas de página y la ruta (sin datos personales).
   - **Respuesta:** declarado (2026-12-12), 5 PDF del panel de Web Analytics del sitio `nataliamartinez.cl`, rango 11/12/2026 a 12/12/2026, capturados a las 14:57 y 14:58 (hora local), sin filtro horario: Visits 5 y Page views 5; rutas `/` 3 y `/zz-prueba-dos` 2; host `nataliamartinez.cl` 5; origen directo 5; navegadores Chrome 3 (159 ×2, 158 ×1) y MobileSafari 16.5 ×2; SO Windows 2, iOS 2, Linux 1; países Brasil 4 y Estados Unidos 1. Datos de campo (RUM, solo 5 vistas): carga P75 3 791 ms, FCP P75 2 908 ms, LCP P75 2 064 ms (únicas muestras: `/zz-prueba-dos`, 2), INP sin datos, CLS 0. No aparecen `/contacto` ni `/zz-prueba-dominio`. Los PDF no distinguen vistas anteriores al corte (14:31 UTC) de posteriores. Ver el criterio de Web Analytics.
5. **Dato:** subdominio `*.workers.dev` de la cuenta · **Para qué criterio:** `*.workers.dev` no sirve el sitio · **Cómo obtenerlo:** es el `<subdominio>` de `<subdominio>.workers.dev` que muestra el panel de Workers y Pages; pásalo sin más datos de la cuenta.
   - **Respuesta:** `felipe-cuevas`.
6. **Dato:** decisión sobre el proyecto de Pages (borrar o desconectar) aplicada · **Para qué criterio:** comportamiento de `pages.dev` · **Cómo obtenerlo:** tras la verificación del agente y al menos 24 h de visitas, aplica la opción elegida y avisa al agente para que mida su código HTTP.
   - **Respuesta:** borrado el 2026-12-11 (~23:30, hora local), antes del corte. `pages.dev` medido: `Non-existent domain`.
7. **Dato:** ID y hora de la versión que despliega Workers Builds tras el merge, y confirmación de que el *build* terminó sin errores · **Para qué criterio:** despliegue tras el merge (tarea 8) · **Cómo obtenerlo:** Worker → Deployments (y el registro del *build*), después del merge; pasa el ID y la hora sin más datos de la cuenta.
   - **Respuesta:** declarado (2026-12-12): primer *build* en `main` a las 14:04 (hora local) con el *deploy command* `npx wrangler deploy` (sin versión): falló con `EBADDEVENGINES`, no desplegó nada y producción siguió en `e36b7a33`. Tras cambiar solo el comando a `pnpm dlx wrangler@4.172.1 deploy`: *build* `d7217cb1`, commit `cce9c7b`, 17:40:29 → 17:41:25 UTC (58 s), Corepack bajó `pnpm` 11.5.0, `pnpm run build` bien, `wrangler` 4.172.1, dos *custom domains* listados, versión `48a6eba2-6aa2-43dd-82ed-78b05b6481b5`, sin errores; el token existente bastó. El log dice «Found 16 new or modified static assets» (2 ya subidos).
8. **Dato:** descripción del token de API que usa Workers Builds · **Para qué criterio:** ninguno de esta iteración; tema del desarrollador registrado en «Decisiones por tomar» · **Cómo obtenerlo:** el desarrollador la completa en el panel; no se pasa el valor del token.
   - **Respuesta:** pendiente.

### Decisiones del desarrollador del 2026-12-12 (cierre)

1. **Caché:** `max-age=14400` incumplido en la 02-05; pasa a la 02-06 (tarea 7), con el riesgo de copia vieja de hasta 4 h.
2. **Ofuscación de correos:** sin acción; `email-decode` no cumplido por causa externa; el correo sigue como `PENDIENTE_CLIENTE`.
3. **Rutas de borde:** acepta `307`, `307`, `404` y `404`.
4. **RDA-012 `Aceptada` y RDA-003 `Reemplazada`:** se mantienen.
5. **Datos del panel:** no entregados (llegó el marcador `[PEGAR]`); `compatibility_date` y el paso (a) en el panel siguen abiertos.

### Decisiones del desarrollador del 2026-12-12 (cierre 2)

1. **Fusión:** hace el merge a `main` ahora, con la iteración en `En revisión`; no pasa a `Terminada`.
2. **Datos del panel:** declarados (capturas del desarrollador); cierran `compatibility_date` como *(cumplido)* y el paso (a) como *(cumplido por decisión)*. El diff del comentario de `compatibility_date` en `wrangler.jsonc` se propone sin aplicar, a la espera de su OK.
3. **Workers Builds:** conectado al repositorio (rama `main`, build `pnpm run build`, deploy `npx wrangler@4.172.1 deploy`, *Preview builds* habilitados, token de API existente). Revierte el despliegue manual y el «fuera de alcance» de la iteración; RDA-014; P-014.
4. **Convención de criterios:** etiqueta en cursiva y `[x]` o `[ ]` (propuesta P-015).

### Decisiones y datos del cierre 3 (2026-12-12)

1. **Corrección del comando:** el que funciona es `pnpm dlx wrangler@4.172.1 deploy`. `npx` falla por `EBADDEVENGINES` (AGENTS.md §6). El comando declarado en el cierre 2 (`npx wrangler@4.172.1 deploy`) no era el configurado: lo configurado era `npx wrangler deploy`.
2. **Preview builds:** sigue habilitado con `npx wrangler preview`, que probablemente falle igual en ramas (no probado); decisión pendiente del desarrollador.
3. **RDA-014:** pasa a `Aceptada` tras la verificación del agente ([bitácora de cierre 3](bitacoras/bitacora-02-05-cierre-3.md)).
4. **Comentario de `compatibility_date` en `wrangler.jsonc`:** no se aplica; queda para la 02-06 (tarea 8) para no provocar otro despliegue ahora.
5. **Estado:** queda en `En revisión`. Solo Web Analytics sigue `(abierto)`: cuando el desarrollador confirme Page views, se propone `Terminada`.

### Decisión del desarrollador del 2026-12-12 (cierre 4)

1. **Web Analytics:** cierra la 02-05 con evidencia indirecta, aceptando que no se probó el registro de visitas posteriores al corte. El criterio queda *(cumplido por decisión)*; la revisión de Page views es un seguimiento sugerido y no bloquea.
2. **Estado:** `Terminada` el 2026-12-12 (sin ningún criterio `(abierto)`). La Épica 02 sigue `En curso`: falta la 02-06.
3. **AUD-01-010:** cerrado con la evidencia de producción de esta iteración ([bitácora de cierre 4](bitacoras/bitacora-02-05-cierre-4.md)).

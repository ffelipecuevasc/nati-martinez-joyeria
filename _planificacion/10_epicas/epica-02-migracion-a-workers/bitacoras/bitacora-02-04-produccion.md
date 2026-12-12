# Bitácora 02-04 · Cloudflare Web Analytics decidido para la migración (verificación en producción)

- **Fecha:** 2026-12-12
- **Agente:** Claude Code · Claude Sonnet 5.5
- **Rama:** `iteracion/02-04-web-analytics-para-la-migracion` (creada por el desarrollador desde `main`, con el árbol limpio y `031ceb3` como último commit)
- **Estado final:** Terminada

## Resumen

Se midió `https://nataliamartinez.cl` el 2026-12-12 a las 03:58 UTC, sin consultar los seis documentos internos (regla de la 02-02). Corre el despliegue de `031ceb3`: el CSS publicado tiene el mismo SHA-256 que el build local. Cada página tiene **dos** etiquetas de `beacon.min.js`, el *snippet* manual (`c03f3b12…4667`) antes de `index.js` y el de Pages (`14df16cd…ffda`, con `defer`) después. Cabeceras, redirecciones y consola siguen como en la 02-03, salvo una observación (`Link`). El desarrollador probó en el panel que durante el traslape el sitio `nataliamartinez.cl` contó la visita y el de Pages no. Con eso se cumplen los criterios y la 02-04 queda `Terminada`.

## Desviación del proceso

La 02-04 se trabajó directamente en `main`, sin rama: el agente empezó a editar con `main` activa sin detenerse a pedir la rama, y el desarrollador commiteó el trabajo en `main` (`031ceb3`), que Pages publicó. No se reescribió historia; el desarrollador creó la rama de la iteración después, solo para este cierre. Se propone una regla de inicio (P-013). Consecuencia práctica: la revisión previa a la fusión no existió para el cambio en las páginas; esta bitácora mide lo ya publicado.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `_planificacion/10_epicas/epica-02-migracion-a-workers/iteracion-02-04-web-analytics-para-la-migracion.md` | `Terminada`; criterios cumplidos; traslape y prueba del panel; `.static` como observación cerrada |
| `_planificacion/10_epicas/epica-02-migracion-a-workers/iteracion-02-05-despliegue-workers-y-dns.md` | Solo la verificación posterior al DNS; recomendación del subdominio de prueba con sus riesgos; SHA-256 de referencia del CSS |
| `_planificacion/10_epicas/epica-02-migracion-a-workers/iteracion-02-06-rendimiento-contra-linea-base.md` | RDA relacionadas y nota sobre el *beacon* y el SHA-256 vigente del CSS |
| `_planificacion/00_producto/decisiones.md` | RDA-013: lo observado reemplaza «no se sabe cuál prevalece»; `.static` aceptada |
| `_planificacion/00_producto/propuestas-documentos-protegidos.md` | P-013 (regla de inicio) |
| `_planificacion/00_producto/registro-pendientes.md` | Estado, backlog, propuesta de `.static` retirada, historial |

La bitácora `bitacora-02-04.md` no se editó.

## Verificación

Todo con `curl` y Playwright (sin `filename`), solo lectura, contra `https://nataliamartinez.cl`. `Date` del servidor 03:56:36 GMT frente al reloj local 03:58:13 UTC: desfase de unos 97 s, como en mediciones anteriores.

**1. Despliegue de `031ceb3`:** `tailwind.css` publicado `200`, 31 910 B, SHA-256 `415e474dbb1fc8308059c7205bf18c9730487b9a87b7599007c2c78708bed6e0`, igual al del build local (`sha256sum` del archivo versionado). El de antes (`e681b79f…`, 31 886 B) ya no se sirve.

**2. Cinco páginas:** `200`, `text/html; charset=utf-8`, 25 394, 15 114, 17 665, 22 703 y 11 677 B: 224 B más que en la 02-03 en cada una: los 222 B del *snippet* más dos saltos de línea. `beacon.min.js` aparece **2 veces** por página (`grep -o | wc -l`):

| Página | Orden en el HTML publicado |
| :----- | :------------------------- |
| inicio, galería, taller, clases, contacto (iguales) | 1.º `<!-- Cloudflare Web Analytics -->` con `type='module'` y token `c03f3b12e641411e8f10ea345a404667`; 2.º `index.js`; 3.º `<!-- Cloudflare Pages Analytics -->` con `defer` y token `14df16cd70804f279676c1a2c457ffda` |

`email-decode` una vez en `/` y en `/contacto`, ninguna en las otras tres.

**3. Redirecciones:** `/galeria.html`, `/taller.html`, `/clases.html`, `/contacto.html`, `/index.html` y `/galeria/`, `/taller/`, `/clases/`, `/contacto/` dan `308` a la URL limpia (`/index.html` a `/`) y terminan en `200` en 1 salto. `www` y `http://`: `https://www…/` `301` (1 salto); `http://nataliamartinez.cl/` `301` (1); `http://www…/` 2 saltos al canónico; `https://www…/galeria.html` 2 saltos a `/galeria`; `https://www…/clases?x=1` `301` conservando la query. Iguales a la 02-03.

**4. Cabeceras:** `nosniff` y `referrer-policy` una sola línea en `/` (`HEAD` y `GET`), `/galeria`, `tailwind.css`, `index.js` y `og-imagen.jpg`. `Cache-Control: max-age=14400` en CSS, JS y JPG; ninguna respuesta envía `strict-transport-security`. `Access-Control-Allow-Origin: *` sigue presente. `/_headers` y `/_redirects`: `200`, `text/html`, 25 394 B (el inicio), sin reglas.

**5. Consola (Playwright, 390 × 844, las cinco páginas):** dos mensajes por página, ambos `net::ERR_BLOCKED_BY_CLIENT` de `https://static.cloudflareinsights.com/beacon.min.js` (uno por etiqueta), y nada más. En el inicio, red: dos peticiones bloqueadas al *beacon* y `email-decode.min.js` con `200`. Estas visitas no se contaron: el *beacon* estaba bloqueado.

**6. `pages.dev`:** `https://natalia-martinez.pages.dev/` responde `200`, como antes (se resuelve en la 02-05).

**Observación: `Link` volvió.** En la 02-03 (producción) `/` ya no enviaba `Link: <https://fonts.googleapis.com>; rel="preconnect"`. Hoy sí lo envía en `/`, `/galeria`, `/taller`, `/clases`, `/contacto` (`HEAD`) y en `/` por `GET`, y también `pages.dev`; no en los recursos de `static/`. No se determinó la causa. La RDA-012 decidió no reproducirla con Workers y no hay acción propuesta.

## Prueba del desarrollador en el panel (declarada por él, 2026-12-12)

Abrió `https://nataliamartinez.cl/zz-prueba-dos` en su navegador, sin bloqueador, con Pages sirviendo y las dos etiquetas presentes. Unos 10 minutos después la ruta apareció **solo** en el sitio `nataliamartinez.cl` (token `c03f3b12…`) y no en el sitio de Pages (`14df16cd…`). El agente no tiene acceso al panel: esto es lo que el desarrollador declara. Es una sola prueba y no se generaliza: lo observado es que, en esa visita, el *snippet* manual contó y el de Pages no. El desarrollador agrega que el sitio de Pages dejó de contar desde el despliegue y que su historial queda en su panel.

## Criterios de aceptación

- [x] Conteo real del *beacon* en el HTML publicado: 2 por página, con token y orden (medición 2).
- [x] Confirmación de datos en el sitio `nataliamartinez.cl`: prueba del desarrollador (arriba), cumplida con sus límites.
- [x] Cabeceras, redirecciones y consola como en la 02-03 (mediciones 3 a 5; la excepción es `Link`).
- [x] `Terminada` antes del paso 2 de la 02-05: el dominio sigue en Pages (`200`) y el paso 2 no se ha ejecutado.

## No se pudo verificar

- Los datos del panel (visitas, rutas y el sitio de Pages «dejó de contar») son declaración del desarrollador; no se midieron.
- Si el sitio de Pages deja de contar siempre o solo en esa visita.
- La causa de que `Link` volviera.

## Decisiones tomadas (por el desarrollador)

- `.static` (+24 B) se acepta: sin `blocklist` ni cambios en `tailwind.config.js`; el SHA-256 de referencia del CSS es `415e474d…d6e0` desde ahora y el tema queda como observación cerrada, no como propuesta. Se retiró la fila de la sección 6 del registro.
- RDA-013 queda `Aceptada`.
- `/zz-prueba-dominio` es el control negativo tras el DNS; la prueba positiva es una página real.
- Subdominio de prueba con `custom_domain` para verificar el Worker antes del corte: recomendación registrada en la 02-05; la decisión sigue en «Decisiones por tomar».

## Pendientes y riesgos

- Dos *beacons* por página hasta el DNS (02-05); después debe quedar uno.
- P-012 y P-013 pendientes de aplicar por el desarrollador.
- El `hostname` del sitio de analítica y el subdominio de prueba (por confirmar en el panel).

## Revisión

- **Resultado frente al objetivo:** el *beacon* versionado está publicado, cuenta visitas en el sitio `nataliamartinez.cl` y no hay hueco de registro antes del DNS.
- **Qué aprendimos:** que existan dos etiquetas no significa que ambos sitios cuenten; solo una visita real revisada en el panel lo muestra. Y editar sin comprobar la rama dejó un cambio publicado sin revisión previa: de ahí P-013.
- **Qué cambia para lo que sigue:** la 02-05 solo verifica lo posterior al DNS y usa `415e474d…d6e0` como SHA-256 del CSS; la 02-06 mide con el *beacon* manual.

## Commit sugerido

`Épica 02 - Iteración 02-04: cierra como Terminada tras medir producción (dos beacons por página) y la prueba del panel, acepta .static, propone P-013 y ajusta las 02-05 y 02-06`

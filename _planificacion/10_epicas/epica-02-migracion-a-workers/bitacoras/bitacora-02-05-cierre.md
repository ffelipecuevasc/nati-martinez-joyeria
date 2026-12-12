# Bitácora 02-05 · Cierre: DNS normal, consola y decisiones del desarrollador

- **Fecha:** 2026-12-12
- **Agente:** Claude Code (Sonnet 5.5)
- **Rama:** iteracion/02-05-despliegue-workers-y-dns
- **Estado final:** En revisión (con cuatro criterios abiertos, ver «Criterios de aceptación»)

> Continúa [bitacora-02-05.md](bitacora-02-05.md), que no se edita. Aquí va solo lo posterior: las decisiones del desarrollador, la medición con el DNS normal y la consola.

## Resumen

El desarrollador cambió el DNS de su equipo y vació la caché. El dominio resuelve sin `--resolve`, las mediciones con `curl` coinciden con las de la bitácora anterior, y la consola de las cinco páginas a 390 × 844 queda con un único mensaje: el *beacon* bloqueado por el navegador de pruebas (línea base §1.3). El correo de contacto se ve completo. Se registran sus cuatro decisiones y la iteración pasa a `En revisión`. Quedan abiertos Web Analytics, el commit en `main` y, porque el desarrollador no pegó los datos del panel, la `compatibility_date` y el paso (a) en el panel.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `bitacoras/bitacora-02-05-cierre.md` | Nueva |
| `iteracion-02-05-despliegue-workers-y-dns.md` | Estado `En revisión`, criterios actualizados con las decisiones y la consola, respuestas de la evidencia |
| `iteracion-02-06-rendimiento-contra-linea-base.md` | Tarea 7 (regla `Cache-Control` para `/static/*`) y riesgo de copia vieja |
| `00_producto/registro-pendientes.md` | Encabezado, estado de la 02-05, decisiones por tomar e historial |

`linea-base-produccion.md` no cambia: ninguna medición difiere de la §1.1 ya registrada.

## Decisiones del desarrollador (2026-12-12)

1. **Caché.** El criterio `max-age=14400` queda **incumplido** en la 02-05 y pasa a la 02-06, con una tarea nueva: proponer, con consulta previa (`_headers` es archivo de configuración), una regla `Cache-Control` para `/static/*` que restituya 4 h. **Riesgo:** los archivos de `static/` no llevan hash en el nombre, así que tras cada despliegue puede haber una copia vieja hasta 4 h. Se decide con mediciones antes y después.
2. **Ofuscación de correos.** No se actúa. `hola@nataliamartinez.cl` no existe y sigue ligado a `PENDIENTE_CLIENTE`. El criterio de `email-decode.min.js` queda **no cumplido por causa externa** (hipótesis sin verificar: la ofuscación de la zona no actúa sobre respuestas del Worker).
3. **Rutas de borde.** Acepta `307`, `307`, `404` y `404` para `/index`, `/index/`, `/galeria.html/` y `/Galeria` (iguales a `wrangler dev`, distintas de Pages). Esos criterios pasan a **cumplidos por decisión**.
4. **RDA.** RDA-012 `Aceptada` y RDA-003 `Reemplazada` se mantienen.

## Datos del panel

El mensaje del desarrollador trajo el marcador `[PEGAR: fecha de compatibilidad…]` sin reemplazar. No hay fecha de compatibilidad del Worker ni confirmación de que la versión `3eedec51…` aparezca en Deployments. Por eso **no se cierran** el criterio de `compatibility_date` ni el del paso (a) en el panel, y `2026-12-07` sigue siendo una inferencia. No se toca `wrangler.jsonc`.

## Verificación (agente, 2026-12-12 15:25 UTC)

- `nslookup nataliamartinez.cl` → resuelve: `104.21.6.9`, `172.67.134.34` y dos IPv6. Respuesta «no autoritativa» del resolvedor del sistema (se muestra `fe80::1`); no se verificó que sea 1.1.1.1.
- `curl` sin `--resolve` (conexión por `2606:4700:3034::6815:609`): `https://nataliamartinez.cl/` → `200`; `https://nataliamartinez.cl/contacto` → `200`; `http://nataliamartinez.cl/` → `301` a `https://nataliamartinez.cl/`. Igual que en la bitácora anterior.
- *Beacon* en el HTML publicado de las cinco páginas: `beacon.min.js` = 1, `c03f3b12` = 1, `14df16cd` = 0.
- Playwright, 390 × 844, sin `filename`, solo `https://nataliamartinez.cl`: inicio, `galeria`, `taller`, `clases` y `contacto` cargan con su título. La consola de cada una tiene **1 mensaje**: `net::ERR_BLOCKED_BY_CLIENT` de `https://static.cloudflareinsights.com/beacon.min.js` (el bloqueo de `--allowed-origins`, línea base §1.3). Sin errores propios del sitio.
- Correo de contacto (snapshot de `/contacto`): enlace `hola@nataliamartinez.cl` completo, con `mailto:hola@nataliamartinez.cl`.

## Criterios de aceptación

Detalle en el archivo de la iteración.

- [x] Consola de las cinco páginas sin errores propios del sitio y *beacon* una vez por página (mediciones de arriba).
- [x] Rutas de borde `307`, `307`, `404`, `404`: cumplido por decisión.
- [ ] `max-age=14400`: incumplido; pasa a la 02-06 (tarea 7).
- [ ] `email-decode.min.js`: no cumplido por causa externa; sin acción.
- [ ] `compatibility_date` y paso (a) en el panel: faltan los datos del panel.
- [ ] Web Analytics registra visitas: lo revisa el desarrollador en el panel, hoy y mañana.
- [ ] `e16c891` en `main`: lo hace el desarrollador con el merge.

## No se pudo verificar

- Fecha de compatibilidad del Worker y versión `3eedec51…` en Deployments (datos del panel no entregados).
- Page views del sitio `nataliamartinez.cl` (panel, acceso del desarrollador).
- Que el resolvedor del equipo sea 1.1.1.1.

## Pendientes y riesgos

- Merge a `main` del desarrollador (incluye `e16c891`).
- Que el desarrollador pegue los datos del panel para cerrar la fecha y el paso (a); si el panel muestra una fecha distinta de `2026-12-07`, se anota y no se corrige sin consulta.
- Correo de contacto (`PENDIENTE_CLIENTE`).
- Pages ya está borrado: no queda decisión sobre `pages.dev`; el efecto sobre el historial de su sitio de Web Analytics sigue sin verificar.

## Revisión

- **Resultado frente al objetivo:** el dominio se sirve desde el Worker con el DNS normal y sin errores propios en consola. Se aceptan por decisión las rutas de borde; la caché de 4 h y la ofuscación quedan fuera de la 02-05 (una en la 02-06, otra sin acción).
- **Qué aprendimos:** la «falla» de la consola de la bitácora anterior era la caché negativa de DNS del equipo, no el sitio. Un marcador `[PEGAR]` sin reemplazar no es dato: el criterio queda abierto en vez de cerrarse con una suposición.
- **Qué cambia para lo que sigue:** la 02-06 mide el rendimiento con `max-age=0` y propone la regla de `/static/*`, con medición antes y después y con el riesgo de copia vieja.

## Commit sugerido

`Épica 02 - Iteración 02-05: pasa a En revisión con consola limpia y DNS normal; registra caché a la 02-06, rutas aceptadas y deja abiertos Web Analytics y el merge` (167 caracteres)

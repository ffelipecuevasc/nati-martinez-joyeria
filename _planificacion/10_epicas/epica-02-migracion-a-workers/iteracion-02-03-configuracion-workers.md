# Iteración 02-03 · Configuración de Workers con recursos estáticos

- **Épica:** 02 · Migración a Cloudflare Workers y Web Analytics
- **Estado:** Terminada
- **Rama sugerida:** iteracion/02-03-configuracion-workers
- **Depende de:** 02-02
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-003 (se reemplaza), RDA-010, RDA-012 (nueva, `Propuesta`)
- **Hallazgos que cierra:** AUD-01-010, solo en parte: configuración versionada, aún sin efecto en producción. Sigue abierto y se cierra en la 02-05, cuando la configuración rija (decisión del desarrollador, 2026-12-11).

## Objetivo

Versionar en `wrangler.jsonc` un Worker que sirve solo los recursos estáticos de `public/`, con URL limpias, sin subdominio `*.workers.dev` ni URL de vista previa, y comprobarlo en local antes de desplegar.

## Punto de partida

- `public/` contiene el sitio completo (02-02).
- Comportamientos que hay que reproducir o cambiar a propósito: los de la lista «reproducir / cambiar / descartar» de `bitacora-02-01.md` (URL limpias con `200`; `.html`, `/index.html` y barra final con `308`; ruta inexistente con `200` y el inicio; cabeceras `nosniff`, `referrer-policy`, `Access-Control-Allow-Origin` y `Link`).
- Documentación de Cloudflare consultada el 2026-12-11: con `auto-trailing-slash`, Workers redirige `/file.html` y `/file/` con **`307`** ([HTML handling](https://developers.cloudflare.com/workers/static-assets/routing/advanced/html-handling/)); sus cabeceras por defecto no incluyen `X-Content-Type-Options`, `Referrer-Policy` ni `Access-Control-Allow-Origin` ([Headers](https://developers.cloudflare.com/workers/static-assets/headers/)). Ambas cosas se confirman midiendo en `wrangler dev`.
- `wrangler` solo lo ejecuta el desarrollador (AGENTS.md §7; decisión del 2026-12-10). El agente puede consultar versiones con `pnpm view` y medir con `curl` un servidor que el desarrollador deje corriendo en `localhost`.

## Alcance y entregables

- `wrangler.jsonc` en la raíz, sin código de Worker (`main` ausente: solo recursos estáticos).
- RDA nueva «Hosting en Cloudflare Workers con recursos estáticos», en estado `Propuesta`, que reemplazará a RDA-003 al aceptarse en la 02-05.
- Verificación local de rutas sobre `wrangler dev` y salida de `wrangler deploy --dry-run`.

## Decisiones del desarrollador

- 2026-12-10: el desarrollador ejecuta `wrangler dev` y `wrangler deploy --dry-run` y deja la salida en «Evidencia del desarrollador». La regla de AGENTS.md no cambia.
- 2026-12-11: nombre del Worker `natalia-martinez`, con `workers_dev: false`.
- 2026-12-11: `not_found_handling: "404-page"`. **No se crea `404.html` en esta iteración:** es contenido y diseño nuevos, fuera del alcance de la Épica 02, y rompería el supuesto de «cinco páginas» de las Épicas 04 y 05. Se mide en `wrangler dev` qué responde Workers a una ruta inexistente mientras ese archivo no exista; si no es un `404` real (código, `content-type` y cuerpo), el agente se detiene y consulta antes de seguir. La «Página 404 propia (`public/404.html`)» queda como propuesta fuera de alcance en el registro, sin planificar.
- 2026-12-11: `Access-Control-Allow-Origin: *` y la cabecera `Link` de *preconnect* se descartan: no se reproducen.
- 2026-12-11: el agente no ejecuta `wrangler`: propone la versión y los comandos exactos y el desarrollador pega la salida sin identificadores de cuenta. Si el código de redirección medido en Workers no es `308`, el agente no decide: entrega las opciones con su efecto. `public/_headers` y `public/_redirects` solo con consulta. La creación de `wrangler.jsonc` es consulta aprobada solo con el alcance del plan técnico y los valores confirmados, y antes de crearla el agente informa la versión de `wrangler` y la `compatibility_date` que propone.
- 2026-12-11 (después): el desarrollador elige `wrangler@4.172.1` y `compatibility_date: "2026-12-07"`. **Motivo:** la 4.172.1 exige Node ≥ 22.12.0, así que el build actual de Pages (Node 22.13.0) la cumple sin subir `NODE_VERSION`, y lleva unas 43 horas más en el registro que la 4.173.1 (2026-12-08 23:36 UTC frente a 2026-12-10 18:44 UTC). La 4.173.1, la estable del momento, exige Node ≥ 22.19.0 y por eso se descarta. **La fecha es una inferencia:** se deriva del número de `workerd` (1.20261207.1) que trae la 4.172.1, sin ejecutar `wrangler` para comprobarla; si `wrangler dev` la ajusta, el desarrollador avisa y se corrige. Consulta aprobada para crear `wrangler.jsonc` con el plan técnico y `name: natalia-martinez`, `404-page` y `workers_dev: false`, sin otros cambios.
- 2026-12-11 (tras la primera medición en `wrangler dev`, 19:11 UTC): (1) la ruta inexistente responde `404` sin cuerpo ni `Content-Type`; el desarrollador lo acepta como `404` real y como **cambio de comportamiento visible** (hoy Pages muestra el inicio con `200`; con esto, una página en blanco), y sigue sin crearse `404.html`; (2) redirecciones: opción B, `public/_redirects` con 9 reglas en `308` (los 4 `.html`, `/index.html` y las 4 URL con barra final), sin comodines; se mide que no haya bucles y cómo se combina con `html_handling`; (3) `public/_headers` solo con `X-Content-Type-Options: nosniff` y `Referrer-Policy: strict-origin-when-cross-origin` para todas las rutas, sin `Cache-Control`; el `Content-Type` `text/javascript; charset=utf-8` de los `.js` (en Pages es `application/javascript`) se anota como cambio benigno; (4) el desarrollador detiene y reinicia `wrangler dev` y avisa con las primeras líneas que imprima; el agente no remide hasta ese aviso.

## Plan técnico

Configuración (valores decididos por el desarrollador el 2026-12-11; la `compatibility_date` es una inferencia, ver «Versión de `wrangler`»):

```jsonc
{
  "name": "natalia-martinez",                  // nombre del Worker (decidido el 2026-12-11)
  "compatibility_date": "2026-12-07",          // inferida del número de workerd 1.20261207.1 (el de wrangler 4.172.1); no comprobada ejecutando wrangler
  "assets": {
    "directory": "./public",
    "html_handling": "auto-trailing-slash",    // /galeria sirve galeria.html; /galeria.html redirige
    "not_found_handling": "404-page"           // decidido el 2026-12-11; sin 404.html se mide qué responde Workers
  },
  "workers_dev": false,                        // sin *.workers.dev
  "preview_urls": false
}
```

- **URL limpias:** `html_handling: "auto-trailing-slash"` es el valor por defecto; se escribe igual para que quede explícito y revisable. El criterio exige que `/galeria` responda `200` y que `/galeria.html`, `/index.html` y `/galeria/` redirijan a la URL limpia con el código que decida el desarrollador (hoy `308`; la documentación de Workers indica `307`; registro, sección 5).
- **Página inexistente:** `404-page` (decidido el 2026-12-11). No se crea `404.html` en esta iteración. Según la documentación consultada, Workers responde con el `404.html` más cercano y `404`; mientras ese archivo no exista, qué responde Workers no está medido: se mide en `wrangler dev` y, si no es un `404` real, la iteración se detiene y el desarrollador decide.
- **Dominios:** `routes` con `custom_domain` **no** va en esta iteración; se agrega en la 02-05, junto al cambio de DNS, para que un despliegue de prueba no tome el dominio de producción.
- **Cabeceras y redirecciones:** medido en `wrangler dev` (2026-12-11 19:11 UTC): Workers no envía `x-content-type-options` ni `referrer-policy` y redirige con `307`. Por decisión del desarrollador se crean `public/_headers` (esas dos cabeceras, para todas las rutas, sin `Cache-Control`) y `public/_redirects` (9 reglas en `308`, sin comodines). `Access-Control-Allow-Origin` y `Link` se descartaron. Según la documentación de Cloudflare consultada el 2026-12-11, ninguno de los dos archivos se sirve como archivo, `308` es un código admitido y las redirecciones se ejecutan antes que las cabeceras; **no consta** el orden entre `_redirects` y `html_handling` ni advertencia sobre bucles, por eso se miden. Las reglas de la zona (`www` → canónico, Always Use HTTPS, caché de 4 h) siguen en la zona y no se duplican.
- **Versión de `wrangler`:** `4.172.1`, elegida por el desarrollador el 2026-12-11 (publicada el 2026-12-08 23:36 UTC, `workerd` 1.20261207.1, `engines.node` `>=22.12.0`). Motivo: el build actual de Pages usa Node 22.13.0 y la cumple sin subir `NODE_VERSION`. La `4.173.1` (la estable del momento, 2026-12-10 18:44 UTC, `workerd` 1.20261208.1) exige Node `>=22.19.0` y se descartó. La `compatibility_date` `2026-12-07` es una **inferencia** del número de `workerd`, no una comprobación; si `wrangler dev` la ajusta, se corrige. El desarrollador la fija en sus comandos (`pnpm dlx wrangler@<versión> …`). No se agrega como dependencia: sería una dependencia nueva sin necesidad, y `npx` falla por `devEngines`.
- **Compilación:** el CSS compilado sigue versionado (RDA-003). Si el despliegue ejecuta o no `pnpm run build` antes de `wrangler deploy` lo decide el desarrollador con el mecanismo de despliegue (02-05).
- **Estándares que aplican:** sin código de servidor (fuera de alcance de la épica), configuración mínima y comentada, sin secretos (`.dev.vars` ignorado desde la 02-02).

## Tareas

1. Lee la lista «reproducir / cambiar / descartar» de `bitacora-02-01.md` y anota qué valor de `assets` cubre cada comportamiento.
2. Consulta la versión estable de `wrangler` con `pnpm view wrangler version` y propónla al desarrollador.
3. Con consulta previa, crea `wrangler.jsonc` con el plan técnico y los valores confirmados (nombre, `compatibility_date`, `not_found_handling`).
4. Pide al desarrollador ejecutar `wrangler dev` (puerto 8787) y `wrangler deploy --dry-run`. Con `wrangler dev` corriendo, mide con `curl` sobre `http://localhost:8787` las cinco URL limpias, sus `.html`, `/index.html`, `/galeria/`, una ruta inexistente y los recursos de `static/` (`-w '%{http_code} %{redirect_url}'`), y con `curl -sI` las cabeceras de `/` y de `tailwind.css` (`x-content-type-options`, `referrer-policy`, `cache-control`). Si la ruta inexistente no responde un `404` real (código, `content-type` y cuerpo), detente y consulta al desarrollador antes de seguir.
5. Comprueba con `curl` que `http://localhost:8787/AGENTS.md`, `/package.json` y `/_planificacion/README.md` **no devuelven su contenido real** (código, `content-type` y cuerpo): `404` (decidido `404-page`; si no es un `404` real, se aplica la condición de la tarea 4). Comprueba también que `/static/css/input/styles.css` responde `200` con su CSS real: está dentro de `public/` y se publica a propósito (RDA-010).
6. Si en la tarea 4 faltan `nosniff` o `referrer-policy`, o el desarrollador decide forzar `308`, crea con consulta previa `public/_headers` o `public/_redirects` y pide repetir `wrangler dev` para medir de nuevo; si no hacen falta, anótalo en la bitácora.
7. Escribe la RDA nueva en estado `Propuesta`, la bitácora y actualiza el registro.

## Tareas del desarrollador

1. Desde la raíz del repositorio, en PowerShell: `$env:WRANGLER_SEND_METRICS="false"` y luego `pnpm dlx wrangler@4.172.1 dev --ip 127.0.0.1 --port 8787`. Si pnpm informa scripts de instalación bloqueados, o `wrangler` pregunta algo, no improvises: pega la salida completa. Con el servidor corriendo, avisa al agente y déjalo hasta que termine de medir (tareas 4 y 5); luego detenerlo con Ctrl+C.
2. Con el servidor detenido, en la misma ventana de PowerShell (con `$env:WRANGLER_SEND_METRICS="false"`), ejecutar `pnpm dlx wrangler@4.172.1 deploy --dry-run` y pegar la salida (sin identificadores de cuenta) en «Evidencia del desarrollador». Si pide iniciar sesión en Cloudflare, no la inicies: pega el mensaje.

## Criterios de aceptación

- [x] `wrangler.jsonc` existe con `name` `natalia-martinez`, `assets.directory` `./public`, `html_handling` explícito, `not_found_handling` `404-page`, `workers_dev: false` y `preview_urls: false`, y sin `main` (lectura del archivo). Evidencia (2026-12-11): releído el archivo y analizado con un analizador de JSON estricto tras quitar los comentarios; claves `name`, `compatibility_date` (`2026-12-07`, inferida), `assets`, `workers_dev` y `preview_urls`, sin `main`, sin `routes` y sin claves fuera del plan. Que `wrangler` lo acepte lo confirma el `--dry-run`.
- [x] `wrangler deploy --dry-run` termina sin errores y lista solo archivos de `public/` (evidencia del desarrollador). **Evidencia** (salida del desarrollador, 2026-12-11, `pnpm dlx wrangler@4.172.1 deploy --dry-run` en PowerShell con `WRANGLER_SEND_METRICS=false`: «Read 33 files from the assets directory …\public», «Total Upload: 0.44 KiB / gzip: 0.31 KiB», «No bindings found.» y «--dry-run: exiting now.»; sin errores, sin petición de sesión y sin scripts bloqueados. La salida nombra solo el directorio `public` pero no lista los archivos; el 33 coincide con los 20 archivos y 13 carpetas de `public/` (conteo del agente con `find`), lo que sugiere, sin comprobarlo, que `wrangler` cuenta también las carpetas.)
- [x] En `wrangler dev`: las cinco URL limpias responden `200`; las cuatro `.html` (`galeria`, `taller`, `clases` y `contacto`) redirigen a la URL limpia con `308` (`curl -w '%{http_code} %{redirect_url}'`). Si el código es otro, se registra y el desarrollador decide antes de seguir. **Evidencia** (2026-12-11 19:34 UTC, `curl` contra `wrangler dev` en `127.0.0.1:8787`): las cinco URL limpias dan `200` `text/html; charset=utf-8` con el tamaño del archivo local; `/galeria.html`, `/taller.html`, `/clases.html` y `/contacto.html` dan `308` a `/galeria`, `/taller`, `/clases` y `/contacto`, y con `-L` terminan en `200` tras 1 salto. Antes de crear `_redirects` el código era `307` (medición de las 19:11 UTC).
- [x] En `wrangler dev`: `/index.html` redirige a `/` y `/galeria/` redirige a `/galeria`, con el mismo código que los `.html` (`308`, forzado con `public/_redirects`), y el resto de las URL con barra final igual (`curl -w '%{http_code} %{redirect_url}'`). Sin bucles (`curl -L` termina en `200`) y con la combinación de `_redirects` y `html_handling` medida. Motivo: hoy los dos responden `308` (bitácora 02-01, tabla 2). **Evidencia** (2026-12-11 19:34 UTC, `curl` contra `wrangler dev` en `127.0.0.1:8787`): `/index.html` da `308` a `/`; `/galeria/`, `/taller/`, `/clases/` y `/contacto/` dan `308` a su URL limpia; las 9 reglas, con `-L --max-redirs 5`, terminan en `200` tras 1 salto y salen con código 0, sin bucles. `_redirects` prevalece sobre `html_handling` (antes `307`) y conserva la consulta (`/galeria.html?x=1` → `308 /galeria?x=1`). Fuera de las 9 reglas, informativo y sin comparar con Pages: `/index` → `307 /`, `/index/` → `307 /index`, `/galeria.html/` y `/Galeria` → `404`.
- [x] En `wrangler dev`: `/`, `tailwind.css` y un recurso de `static/` envían `x-content-type-options: nosniff` y `referrer-policy: strict-origin-when-cross-origin` desde `public/_headers` (`curl -sI`), y `/_headers` y `/_redirects` no se sirven como archivos. Motivo: Pages las envía hoy y Workers no las envía por defecto (medido el 2026-12-11). **Evidencia** (2026-12-11 19:34 UTC, `curl` contra `wrangler dev` en `127.0.0.1:8787`): `nosniff` y `strict-origin-when-cross-origin` con el valor exacto en `/`, `/galeria`, `tailwind.css`, `index.js`, `og-imagen.jpg` y `favicon.svg`, y también en la respuesta `308` y en el `404`; `Access-Control-Allow-Origin` y `Link` ausentes; `/_headers` y `/_redirects` dan `404`, 0 B, con `GET` y con `HEAD`. El `Content-Type` de los `.js` es `text/javascript; charset=utf-8` (cambio benigno anotado).
- [x] En `wrangler dev`: la ruta inexistente responde `404` con `404-page` y sin `404.html`. Medido sin cuerpo y sin `Content-Type`; el desarrollador lo aceptó el 2026-12-11 como `404` real y como cambio visible (página en blanco). Se remide sin cambios tras agregar `_headers` y `_redirects`, y los tres documentos internos de la tarea 5 también responden `404`. `/static/css/input/styles.css` responde `200` con su CSS real: se publica a propósito (RDA-010). **Evidencia** (2026-12-11 19:34 UTC, `curl` contra `wrangler dev` en `127.0.0.1:8787`): `/no-existe` y `/static/no-existe.css` dan `404`, sin `Content-Type`, 0 B (igual que a las 19:11 UTC); `/AGENTS.md`, `/package.json` y `/_planificacion/README.md` dan lo mismo; `/static/css/input/styles.css` da `200` con su CSS (16 366 B, igual al local). `public/404.html` no existe.
- [x] RDA nueva en `decisiones.md`, estado `Propuesta`, con su fila en la tabla índice. **Evidencia** (RDA-012 en `decisiones.md`, estado `Propuesta`, y su fila en la tabla índice)
- [x] Tras fusionar y desplegar en Pages (verificación en producción, 2026-12-11 20:04 UTC): las cinco páginas `200`, las nueve redirecciones `308` al destino correcto, `www` y `http://` sin cambios, `nosniff` y `referrer-policy` una sola vez, `/_headers` y `/_redirects` sin servirse, CSS con el SHA-256 `e681b79f…3cc6`, *beacon* y `email-decode` presentes. Evidencia en [bitacora-02-03-produccion.md](bitacoras/bitacora-02-03-produccion.md). El despliegue en el panel de Cloudflare lo declara el desarrollador («despliegue revisado y correcto, 2026-12-11»); el agente no lo midió.

## Riesgos

- **Código de la redirección de `.html`:** medido `307` en Workers (Pages responde `308`). El desarrollador eligió forzar `308` con `public/_redirects` (opción B). Riesgos de esa opción: un archivo más que mantener, que no se sepa cómo se combina con `html_handling` (por eso se mide) y la posibilidad de bucles (se mide con `curl -L`).
- **Página inexistente (cambio de comportamiento visible, aceptado el 2026-12-11):** hoy Pages responde `200` con el inicio (bitácora 02-01). Con `404-page` y sin `404.html`, Workers respondió `404` sin cuerpo ni `Content-Type` en `wrangler dev`: quien visite una URL inexistente verá una página en blanco o la pantalla de error del navegador. Se midió en local, no en producción.
- Si el desarrollador no puede ejecutar `wrangler dev`, la verificación de rutas pasa entera a la 02-05, en producción.
- **Fusionar a `main` antes de la 02-05 también afecta a Pages:** el proyecto de Pages sirve hoy producción desde `public/` y, según su documentación, procesa `public/_headers` y `public/_redirects` (sin servirlos como archivos). Esas reglas coinciden con lo que Pages ya hace (`308` y las dos cabeceras), pero no se midió su efecto en Pages. De `wrangler.jsonc` en la raíz, la documentación de Pages no dice qué hace un build conectado a Git con un archivo Wrangler sin `pages_build_output_dir` (solo que, sin esa clave, el archivo se usa para desarrollo local) ni menciona la clave `assets`: **no consta**. Tras fusionar conviene revisar el registro del despliegue de Pages y repetir la verificación de producción de la 02-02 (páginas, redirecciones y cabeceras); la vía de vuelta es el «Rollback» ya decidido en la 02-02. Documentación consultada el 2026-12-11.

## Fuera de alcance

- Desplegar, configurar dominios o DNS (02-05).
- Web Analytics (02-04).
- Código de servidor en el Worker.
- Crear `public/404.html` (propuesta fuera de alcance en el registro, sección 6).

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Nombre del Worker: `natalia-martinez`, decidido el 2026-12-11.
- `not_found_handling`: `404-page`, decidido el 2026-12-11 (sin crear `404.html`). `Access-Control-Allow-Origin: *` y `Link`: descartados el mismo día.
- Código de las redirecciones: medido `307`; decidida la opción B (`308` forzado con `public/_redirects`, 9 reglas).
- Versión de `wrangler` (`4.172.1`) y `compatibility_date` (`2026-12-07`, inferida): confirmadas el 2026-12-11. `wrangler.jsonc` creado con consulta aprobada.
- Salidas de `wrangler dev` y `wrangler deploy --dry-run`.

## Evidencia del desarrollador

`wrangler` está prohibido para el agente (AGENTS.md §7 y `deny` de `.claude/settings.json`), y el desarrollador decidió el 2026-12-10 ejecutarlo él. El agente completa fecha, hora y commit al ejecutar la iteración.

- **Fecha y hora de las pruebas:** 2026-12-11 19:11 UTC (primera medición) y 19:34 UTC (remedición tras crear `public/_headers` y `public/_redirects`), en la rama `iteracion/02-03-configuracion-workers` con HEAD `5d57e12` más los cambios sin confirmar. Falta la salida de `wrangler deploy --dry-run`.
- **Commit desplegado:** — (no se despliega en esta iteración)

### Qué intentó el agente

| Dato | Qué intentó | Por qué no pudo |
| :--- | :---------- | :-------------- |
| Salida de `wrangler deploy --dry-run` | Validar la configuración leyendo el archivo | Solo `wrangler` confirma que la configuración es válida y qué archivos sube; el agente no puede ejecutarlo |
| Servidor `wrangler dev` | Servir `public/` con `python -m http.server` | Ese servidor no aplica `html_handling` ni `not_found_handling`; no reproduce Workers |

### Qué necesita del desarrollador

1. **Dato:** servidor `wrangler dev` corriendo en `http://127.0.0.1:8787` · **Para qué criterio:** rutas en `wrangler dev` · **Cómo obtenerlo:** en PowerShell, desde la raíz: `$env:WRANGLER_SEND_METRICS="false"` y `pnpm dlx wrangler@4.172.1 dev --ip 127.0.0.1 --port 8787`; pega las primeras líneas que imprime (por si ajusta la fecha) y avisa al agente; las opciones `--ip` y `--port` no las verifiqué porque no ejecuto `wrangler`.
   - **Respuesta:** servidor corriendo y medido el 2026-12-11 a las 19:11 UTC y, tras reiniciarlo con los archivos nuevos, a las 19:34 UTC. Las primeras líneas de arranque no se entregaron.
2. **Dato:** salida de `pnpm dlx wrangler@4.172.1 deploy --dry-run` · **Para qué criterio:** dry-run sin errores · **Cómo obtenerlo:** con el servidor detenido, en PowerShell, desde la raíz y con `$env:WRANGLER_SEND_METRICS="false"`; pega la salida aquí, quitando identificadores de cuenta. Si pide iniciar sesión en Cloudflare, no la inicies: pega el mensaje. No verifiqué si lo pide.
   - **Respuesta:** entregada el 2026-12-11: `wrangler 4.172.1 (update available 4.173.1)`, `Read 33 files from the assets directory …\public`, `Total Upload: 0.44 KiB / gzip: 0.31 KiB`, `No bindings found.`, `--dry-run: exiting now.` Sin inicio de sesión ni scripts bloqueados.

## Cierre

- **Fecha y estado:** 2026-12-11, `Terminada`. AUD-01-010 queda **parcial** («configuración versionada, aún sin efecto en producción») y se cierra en la 02-05.
- **Resultado frente al objetivo:** cumplido. `wrangler.jsonc` (con `public/_redirects` y `public/_headers`) versiona el Worker de recursos estáticos y se comprobó en `wrangler dev`, con `--dry-run` y, ya fusionado, sin regresiones en producción. RDA-012 sigue en `Propuesta` hasta que la 02-05 la haga regir.
- **Qué aprendimos:** los valores por defecto de Workers difieren de Pages en el código de redirección, las cabeceras y el `404`; fusionar archivos de Workers modifica lo que Pages sirve (la cabecera `Link` dejó de enviarse); y la `compatibility_date` `2026-12-07` sigue siendo una inferencia.
- **Qué cambia para lo que sigue:** la 02-05 usa `wrangler@4.172.1`, compara `/index`, `/index/`, `/galeria.html/` y `/Galeria`, y confirma la fecha de compatibilidad; la 02-06 anota que `Link` ya no se envía.
